class Brand {
  const Brand({
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    required this.categoryLabelAr,
    required this.roleAr,
    required this.summaryAr,
    required this.coverImage,
    required this.accentHex,
    required this.monogram,
    required this.logoPath,
    required this.hasLogo,
    this.platforms = const <BrandPlatform>[],
    this.reels = const <BrandReel>[],
    this.stats = const <BrandStat>[],
  });

  final String slug;
  final String nameAr;
  final String nameEn;
  final String categoryLabelAr;
  final String roleAr;
  final String summaryAr;
  final String coverImage;
  final String accentHex;
  final String monogram;

  /// مسار الشعار في موقع الويب (SVG). لا يُعرض حاليًا لأن عرض SVG يحتاج حزمة
  /// إضافية؛ الواجهة تستخدم الـmonogram بدلًا منه.
  final String? logoPath;
  final bool hasLogo;

  /// منصات وريلز وأرقام البراند من الداشبورد (فاضية في البيانات المدمجة).
  final List<BrandPlatform> platforms;
  final List<BrandReel> reels;
  final List<BrandStat> stats;
}

class BrandPlatform {
  const BrandPlatform({required this.label, this.url, this.followers});
  final String label;
  final String? url;
  final String? followers;
}

class BrandReel {
  const BrandReel({required this.title, this.image, this.videoUrl, this.views});
  final String title;
  final String? image;
  final String? videoUrl;
  final String? views;
}

class BrandStat {
  const BrandStat({required this.label, required this.value});
  final String label;
  final String value;
}

class Department {
  const Department({
    required this.slug,
    required this.titleAr,
    required this.titleShortAr,
    required this.titleEn,
    required this.description,
    required this.image,
    required this.accentHex,
  });
  final String slug;
  final String titleAr;
  final String titleShortAr;
  final String titleEn;
  final String description;
  final String? image;
  final String accentHex;
}

/// قسم نصي من page_sections في الداشبورد (رئيسية/تواصل/خصوصية/شروط...).
class PageSection {
  const PageSection({
    required this.page,
    required this.key,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.image,
  });
  final String page;
  final String key;
  final String title;
  final String subtitle;
  final String body;
  final String? image;
}

class HeroSlide {
  const HeroSlide({
    required this.tag,
    required this.headline,
    required this.supportingText,
    required this.ctaLabel,
    required this.image,
    required this.accentHex,
    this.mobileImage,
  });

  final String tag;
  final String headline;
  final String supportingText;
  final String ctaLabel;
  final String image;

  /// صورة الموبايل من الداشبورد لو موجودة، وإلا image.
  final String? mobileImage;
  final String accentHex;
}

class AgencyService {
  const AgencyService({
    required this.id,
    required this.titleShort,
    required this.title,
    required this.subtitleEn,
    required this.description,
    required this.image,
    required this.accentHex,
    required this.highlights,
    this.isAi = false,
  });

  final String id;
  final String titleShort;
  final String title;
  final String subtitleEn;
  final String description;
  final String? image;
  final String accentHex;
  final List<String> highlights;
  final bool isAi;
}

class PricingFeature {
  const PricingFeature(this.text, {this.highlight = false});

  final String text;
  final bool highlight;
}

class PricingTier {
  const PricingTier({
    required this.id,
    required this.name,
    required this.tagline,
    required this.price,
    required this.priceNote,
    required this.cta,
    required this.badge,
    required this.accentHex,
    required this.features,
    this.isPopular = false,
  });

  final String id;
  final String name;
  final String tagline;

  /// في الموقع الحالي السعر غير محدد ويظهر «تواصل معنا» — لا أرقام مختلقة.
  final String price;
  final String priceNote;
  final String cta;
  final String? badge;
  final String accentHex;
  final List<PricingFeature> features;
  final bool isPopular;
}

class FaqItem {
  const FaqItem(this.question, this.answer);

  final String question;
  final String answer;
}
