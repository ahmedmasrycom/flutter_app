import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/data/brands_data.dart';
import 'package:flutter_app/data/contact_logic.dart';
import 'package:flutter_app/data/content_data.dart';
import 'dart:convert';

import 'package:flutter_app/main.dart';
import 'package:flutter_app/data/app_content.dart';
import 'package:flutter_app/services/content_service.dart';
import 'package:flutter_app/services/mascot_chat_service.dart';
import 'package:flutter_app/data/models.dart';
import 'package:flutter_app/widgets/brand_reels_section.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  // منع google_fonts من محاولة الشبكة في الاختبارات
  GoogleFonts.config.allowRuntimeFetching = false;

  test('بيانات الشركاء 22 براندًا بمعرفات فريدة', () {
    expect(kBrands.length, 22);
    expect(kBrands.map((brand) => brand.slug).toSet().length, 22);
    expect(brandBySlug('mazaya-mobile-store')?.nameAr, 'مزايا موبايل ستور');
  });

  test('slug غير معروف يرجع null بأمان', () {
    expect(brandBySlug('unknown-brand'), isNull);
  });

  test('الخدمات 11 والباقات 3 من غير أسعار رقمية مختلقة', () {
    expect(kServices.length, 11);
    expect(kPricingTiers.length, 3);
    for (final tier in kPricingTiers) {
      expect(tier.price, 'تواصل معنا');
    }
  });

  test('نموذج التواصل الفارغ يفشل في كل الحقول', () {
    final errors = validateContactForm(
      const ContactFormData(
        name: '',
        brandName: '',
        activityType: '',
        platforms: [],
        location: '',
        phone: '',
      ),
    );
    expect(errors.keys, containsAll(<String>[
      'name',
      'brandName',
      'activityType',
      'platforms',
      'location',
      'phone',
    ]));
  });

  test('نموذج تواصل سليم يعدي ورسالته تحتوي البيانات', () {
    const data = ContactFormData(
      name: 'أحمد',
      brandName: 'براند تجريبي',
      activityType: 'متجر إلكتروني',
      platforms: ['فيسبوك'],
      location: 'القاهرة',
      phone: '01012345678',
    );
    expect(validateContactForm(data), isEmpty);
    final message = buildWhatsAppMessage(data, topicLabel: 'باقة النمو');
    expect(message, contains('باقة النمو'));
    expect(message, contains('براند تجريبي'));
    expect(buildWhatsAppUri(data).host, 'wa.me');
  });

  testWidgets('التطبيق يفتح بالعربية مع التنقل السفلي', (tester) async {
    await tester.pumpWidget(const MasrykooApp());
    await tester.pump();
    expect(find.text('مصريكو ميديا'), findsWidgets);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('الخدمات'), findsWidgets);
    expect(find.text('البراندات'), findsOneWidget);
    expect(find.text('استشارة مجانية'), findsOneWidget);
    expect(find.text('الأعمال'), findsOneWidget);
    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
    // تفريغ الشجرة لإلغاء مؤقتات التشغيل التلقائي والظهور التدريجي
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 6));
  });

  test('مساعد الماسكوت يرجع fallback عند فشل الشبكة', () async {
    final service = MascotChatService(
      client: MockClient((request) async => throw Exception('offline')),
    );
    final result = await service.sendMessage('إيه الخدمات؟', const []);
    expect(result.fallback, isTrue);
    expect(result.reply, MascotChatService.fallbackReply);
  });

  test('مساعد الماسكوت يقرأ رد نقطة السيرفر', () async {
    final service = MascotChatService(
      client: MockClient((request) async {
        expect(request.url.host, 'masrykoo-website-chi.vercel.app');
        expect(request.url.path, '/api/mascot-chat');
        return http.Response(
          jsonEncode({'reply': 'أهلًا بيك في مصريكو ميديا', 'fallback': false}),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }),
    );
    final result = await service.sendMessage('سلام', const []);
    expect(result.fallback, isFalse);
    expect(result.reply, contains('مصريكو'));
  });

  test('المحتوى بييجي من Supabase وبيستبدل المدمج', () async {
    final service = ContentService(
      client: MockClient((request) async {
        if (request.url.path.endsWith('/hero_slides')) {
          return http.Response(
            jsonEncode([
              {
                'tag': 'وسم',
                'headline': 'عنوان من الداشبورد',
                'supporting_text': 'نص',
                'cta_label': 'ابدأ',
                'image_url': '/images/hero-studio.jpg',
                'mobile_image_url': '/images/mobile.jpg',
                'accent_hex': '#38BDF8',
              },
            ]),
            200,
            headers: {'content-type': 'application/json; charset=utf-8'},
          );
        }
        return http.Response('[]', 200);
      }),
    );
    final loaded = await service.loadRemoteContent();
    expect(loaded, isTrue);
    expect(AppContent.heroSlides.first.headline, 'عنوان من الداشبورد');
    expect(
      AppContent.heroSlides.first.mobileImage,
      'https://masrykoo-website-chi.vercel.app/images/mobile.jpg',
    );
    // الجداول الفاضية ما مسحتش البيانات المدمجة.
    expect(AppContent.services.length, 11);
    expect(AppContent.brands.length, 22);
  });

  test('حفظ الطلب بيروح leads بمصدر app', () async {
    late Map<String, dynamic> sent;
    final service = ContentService(
      client: MockClient((request) async {
        expect(request.url.path, '/rest/v1/leads');
        sent = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response('', 201);
      }),
    );
    final saved = await service.saveLead(
      const ContactFormData(
        name: 'أحمد',
        brandName: 'براند',
        activityType: 'متجر',
        platforms: ['فيسبوك'],
        location: 'القاهرة',
        phone: '01012345678',
      ),
      topicLabel: 'استشارة مجانية',
    );
    expect(saved, isTrue);
    expect(sent['source'], 'app');
    expect(sent['request_type'], 'consultation');
    expect(sent['status'], 'new');
  });

  testWidgets('قسم ريلز البراند ظاهر دايمًا بخانات مستنية النشر', (tester) async {
    final brand = kBrands.first;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(children: [BrandReelsSection(brand: brand)]),
        ),
      ),
    );
    expect(find.text('ريلز البراند'), findsOneWidget);
    expect(find.textContaining('مستنية نشر ريلز البراند'), findsWidgets);
    expect(find.text('ريل 1'), findsOneWidget);
    expect(find.text('ريل 9'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('الريلز المنشورة بتظهر بعنوانها ومشاهداتها', (tester) async {
    final base = kBrands.first;
    final brand = Brand(
      slug: base.slug,
      nameAr: base.nameAr,
      nameEn: base.nameEn,
      categoryLabelAr: base.categoryLabelAr,
      roleAr: base.roleAr,
      summaryAr: base.summaryAr,
      coverImage: base.coverImage,
      accentHex: base.accentHex,
      monogram: base.monogram,
      logoPath: base.logoPath,
      hasLogo: base.hasLogo,
      reels: const [BrandReel(title: 'ريل منشور', views: '1200')],
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(children: [BrandReelsSection(brand: brand)]),
        ),
      ),
    );
    expect(find.text('ريل منشور'), findsWidgets);
    expect(find.text('1200 مشاهدة'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
  });
}
