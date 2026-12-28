import 'dart:convert';

import 'package:http/http.dart' as http;

import '../data/app_config.dart';
import '../data/app_content.dart';
import '../data/brands_data.dart';
import '../data/contact_logic.dart';
import '../data/models.dart';

/// ربط التطبيق بنفس Supabase بتاع الموقع والداشبورد.
/// القراءة بالمفتاح العام وRLS بيوري المنشور بس؛ أي فشل شبكة
/// بيخلي التطبيق على البيانات المدمجة (fallback) من غير ما يقع.
class ContentService {
  ContentService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Map<String, String> get _headers => <String, String>{
        'apikey': AppConfig.supabaseAnonKey,
        'Authorization': 'Bearer ${AppConfig.supabaseAnonKey}',
      };

  Future<List<Map<String, dynamic>>> _published(String table) async {
    try {
      final uri = Uri.parse(
        '${AppConfig.supabaseUrl}/rest/v1/$table'
        '?select=*&is_published=eq.true&order=sort_order.asc,created_at.asc',
      );
      final response =
          await _client.get(uri, headers: _headers).timeout(
                const Duration(seconds: 6),
              );
      if (response.statusCode != 200) return const [];
      final data = jsonDecode(response.body);
      if (data is! List) return const [];
      return data.whereType<Map<String, dynamic>>().toList();
    } catch (_) {
      return const [];
    }
  }

  /// بيحمل كل المحتوى المنشور ويستبدل اللي وصل فعلًا بس.
  /// بيرجع true لو أي جدول رجع بيانات من قاعدة البيانات.
  Future<bool> loadRemoteContent() async {
    final results = await Future.wait(<Future<List<Map<String, dynamic>>>>[
      _published('hero_slides'),
      _published('services'),
      _published('departments'),
      _published('packages'),
      _published('brand_profiles'),
      _published('showcase_items'),
      _published('faqs'),
      _published('page_sections'),
      _settings(),
    ]);
    var loaded = false;

    final slides = results[0].map(_slideFromRow).whereType<HeroSlide>().toList();
    if (slides.isNotEmpty) {
      AppContent.heroSlides = slides;
      loaded = true;
    }
    final services =
        results[1].map(_serviceFromRow).whereType<AgencyService>().toList();
    if (services.isNotEmpty) {
      AppContent.services = services;
      loaded = true;
    }
    final departments =
        results[2].map(_departmentFromRow).whereType<Department>().toList();
    if (departments.isNotEmpty) {
      AppContent.departments = departments;
      loaded = true;
    }
    final tiers = results[3].map(_tierFromRow).whereType<PricingTier>().toList();
    if (tiers.isNotEmpty) {
      AppContent.pricingTiers = tiers;
      loaded = true;
    }
    // ريلز/إعلانات كل براند من showcase_items بمفتاح brand_slug.
    final showcaseByBrand = <String, List<BrandReel>>{};
    for (final row in results[5]) {
      final slug = _text(row['brand_slug']);
      final reel = _reelFromRow(row);
      if (slug != null && reel != null) {
        showcaseByBrand.putIfAbsent(slug, () => <BrandReel>[]).add(reel);
      }
    }
    final brands = results[4]
        .map((row) => _brandFromRow(row, showcaseByBrand))
        .whereType<Brand>()
        .toList();
    if (brands.isNotEmpty) {
      AppContent.brands = brands;
      loaded = true;
    }
    final faqs = results[6]
        .where((row) => _text(row['page']) == 'pricing')
        .map(_faqFromRow)
        .whereType<FaqItem>()
        .toList();
    if (faqs.isNotEmpty) {
      AppContent.pricingFaq = faqs;
      loaded = true;
    }
    final sections = <String, PageSection>{};
    for (final row in results[7]) {
      final section = _sectionFromRow(row);
      if (section != null) sections[section.key] = section;
    }
    if (sections.isNotEmpty) {
      AppContent.sections = sections;
      loaded = true;
    }
    final settings = <String, String>{};
    for (final row in results[8]) {
      final key = _text(row['key']);
      final value = _text(row['value']);
      if (key != null && value != null) settings[key] = value;
    }
    if (settings.isNotEmpty) {
      AppContent.settings = settings;
      loaded = true;
    }

    AppContent.loadedFromRemote = loaded;
    if (loaded) AppContent.version.value++;
    return loaded;
  }

  Future<List<Map<String, dynamic>>> _settings() async {
    try {
      final uri = Uri.parse(
        '${AppConfig.supabaseUrl}/rest/v1/site_settings?select=key,value',
      );
      final response =
          await _client.get(uri, headers: _headers).timeout(
                const Duration(seconds: 6),
              );
      if (response.statusCode != 200) return const [];
      final data = jsonDecode(response.body);
      if (data is! List) return const [];
      return data.whereType<Map<String, dynamic>>().toList();
    } catch (_) {
      return const [];
    }
  }

  /// حفظ طلب تواصل/استشارة في نفس جدول leads بتاع الموقع، بمصدر app.
  /// بيرجع false عند أي فشل عشان تدفق واتساب يكمل زي الموقع.
  Future<bool> saveLead(
    ContactFormData data, {
    String? topicLabel,
  }) async {
    final isPackage = topicLabel != null &&
        AppContent.pricingTiers.any((tier) => tier.name == topicLabel);
    final isConsultation = topicLabel != null && topicLabel.contains('استشارة');
    try {
      final uri = Uri.parse('${AppConfig.supabaseUrl}/rest/v1/leads');
      final response = await _client
          .post(
            uri,
            headers: <String, String>{
              ..._headers,
              'Content-Type': 'application/json',
              'Prefer': 'return=minimal',
            },
            body: jsonEncode(<String, dynamic>{
              'name': sanitizeSingleLine(data.name),
              'whatsapp': normalizePhone(data.phone),
              'business_name': sanitizeSingleLine(data.brandName),
              'activity': sanitizeSingleLine(data.activityType),
              'platforms': data.platforms,
              'request_type': isPackage
                  ? 'package'
                  : (isConsultation ? 'consultation' : 'contact'),
              'package_name': isPackage ? topicLabel : null,
              'message':
                  'مكان البراند: ${sanitizeSingleLine(data.location)}'
                      '${topicLabel == null ? '' : ' — الاهتمام: ${sanitizeSingleLine(topicLabel)}'}',
              'status': 'new',
              'source': 'app',
            }),
          )
          .timeout(const Duration(seconds: 8));
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (_) {
      return false;
    }
  }
}

String? _text(dynamic value) {
  if (value is String && value.trim().isNotEmpty) return value.trim();
  if (value is num) return value.toString();
  return null;
}

List<String> _stringList(dynamic value) {
  if (value is List) {
    return value.map(_text).whereType<String>().toList();
  }
  return const <String>[];
}

/// الصور النسبية من الداشبورد (/images/...) بتتكمل بعنوان الموقع الجديد،
/// وروابط Storage الكاملة بتفضل زي ما هي.
String? _imageUrl(dynamic value) {
  final text = _text(value);
  if (text == null) return null;
  if (text.startsWith('http')) return text;
  if (text.startsWith('/')) return '${AppConfig.siteUrl}$text';
  return text;
}

HeroSlide? _slideFromRow(Map<String, dynamic> row) {
  final headline = _text(row['headline']);
  if (headline == null) return null;
  return HeroSlide(
    tag: _text(row['tag']) ?? '',
    headline: headline,
    supportingText: _text(row['supporting_text']) ?? '',
    ctaLabel: _text(row['cta_label']) ?? 'اكتشف خدماتنا',
    image: _imageUrl(row['image_url']) ?? 'assets/images/hero-studio.jpg',
    mobileImage: _imageUrl(row['mobile_image_url']),
    accentHex: _text(row['accent_hex']) ?? '#2563EB',
  );
}

AgencyService? _serviceFromRow(Map<String, dynamic> row) {
  final title = _text(row['title']);
  if (title == null) return null;
  return AgencyService(
    id: _text(row['slug']) ?? _text(row['id']) ?? title,
    titleShort: _text(row['title_short']) ?? title,
    title: title,
    subtitleEn: _text(row['subtitle_en']) ?? '',
    description: _text(row['description']) ?? '',
    image: _imageUrl(row['image_url']),
    accentHex: _text(row['accent_hex']) ?? '#2563EB',
    highlights: _stringList(row['highlights']),
    isAi: row['is_ai'] == true,
  );
}

Department? _departmentFromRow(Map<String, dynamic> row) {
  final title = _text(row['title_ar']);
  if (title == null) return null;
  return Department(
    slug: _text(row['slug']) ?? title,
    titleAr: title,
    titleShortAr: _text(row['title_short_ar']) ?? title,
    titleEn: _text(row['title_en']) ?? '',
    description: _text(row['description']) ?? '',
    image: _imageUrl(row['image_url']),
    accentHex: _text(row['accent_hex']) ?? '#2563EB',
  );
}

PricingTier? _tierFromRow(Map<String, dynamic> row) {
  final name = _text(row['name']);
  if (name == null) return null;
  final badge = _text(row['badge']);
  return PricingTier(
    id: _text(row['slug']) ?? name,
    name: name,
    tagline: _text(row['tagline']) ?? _text(row['description']) ?? '',
    // سعر الداشبورد لو مكتوب، وإلا «تواصل معنا» من غير سعر مخترع.
    price: _text(row['price_label']) ?? 'تواصل معنا',
    priceNote: _text(row['price_note']) ?? '',
    cta: _text(row['cta_label']) ?? 'تواصل معنا',
    badge: badge,
    accentHex: _text(row['accent_hex']) ?? '#38BDF8',
    isPopular: row['is_featured'] == true || badge != null,
    features: _stringList(row['features'])
        .map((text) => PricingFeature(text))
        .toList(),
  );
}

BrandReel? _reelFromRow(Map<String, dynamic> row) {
  final title = _text(row['title']) ?? _text(row['name']);
  final image = _imageUrl(row['image_url'] ?? row['cover_url']);
  if (title == null && image == null) return null;
  return BrandReel(
    title: title ?? 'ريل',
    image: image,
    videoUrl: _text(row['video_url'] ?? row['link_url'] ?? row['url']),
    views: _text(row['views']),
  );
}

Brand? _brandFromRow(
  Map<String, dynamic> row,
  Map<String, List<BrandReel>> showcaseByBrand,
) {
  final slug = _text(row['slug']);
  final nameAr = _text(row['name_ar']);
  if (slug == null || nameAr == null) return null;
  // fallback محلي لنفس البراند عشان المونوغرام واللوجو المدمج يفضلوا.
  Brand? local;
  for (final brand in kBrands) {
    if (brand.slug == slug) local = brand;
  }
  final logoUrl = _text(row['logo_url']);
  final platforms = <BrandPlatform>[];
  final rawPlatforms = row['platforms'];
  if (rawPlatforms is List) {
    for (final item in rawPlatforms.whereType<Map<String, dynamic>>()) {
      final label = _text(item['label']) ?? _text(item['platform']);
      if (label == null) continue;
      platforms.add(BrandPlatform(
        label: label,
        url: _text(item['url']),
        followers: _text(item['followers']),
      ));
    }
  }
  final stats = <BrandStat>[];
  final rawStats = row['stats'];
  if (rawStats is List) {
    for (final item in rawStats.whereType<Map<String, dynamic>>()) {
      final label = _text(item['label']);
      final value = _text(item['value']);
      if (label != null && value != null) {
        stats.add(BrandStat(label: label, value: value));
      }
    }
  }
  final reels = <BrandReel>[...?showcaseByBrand[slug]];
  final rawReels = row['reels'];
  if (rawReels is List) {
    for (final item in rawReels.whereType<Map<String, dynamic>>()) {
      final reel = _reelFromRow(item);
      if (reel != null) reels.add(reel);
    }
  }
  return Brand(
    slug: slug,
    nameAr: nameAr,
    nameEn: _text(row['name_en']) ?? local?.nameEn ?? '',
    categoryLabelAr: _text(row['category']) ?? local?.categoryLabelAr ?? '',
    roleAr: _text(row['role_ar']) ?? local?.roleAr ?? '',
    summaryAr:
        _text(row['description']) ?? _text(row['summary']) ?? local?.summaryAr ?? '',
    coverImage: _imageUrl(row['cover_mobile_url'] ?? row['cover_url']) ??
        local?.coverImage ??
        'assets/images/hero-studio.jpg',
    accentHex: _text(row['accent_hex']) ?? local?.accentHex ?? '#38BDF8',
    monogram: _text(row['monogram']) ?? local?.monogram ?? nameAr,
    logoPath: logoUrl,
    hasLogo: logoUrl != null || (local?.hasLogo ?? false),
    platforms: platforms,
    reels: reels,
    stats: stats,
  );
}

FaqItem? _faqFromRow(Map<String, dynamic> row) {
  final question = _text(row['question']);
  final answer = _text(row['answer']);
  if (question == null || answer == null) return null;
  return FaqItem(question, answer);
}

PageSection? _sectionFromRow(Map<String, dynamic> row) {
  final key = _text(row['section_key']);
  if (key == null) return null;
  return PageSection(
    page: _text(row['page']) ?? '',
    key: key,
    title: _text(row['title']) ?? '',
    subtitle: _text(row['subtitle']) ?? '',
    body: _text(row['body']) ?? '',
    image: _imageUrl(row['image_url']),
  );
}
