import 'package:flutter/foundation.dart';

import 'brands_data.dart';
import 'content_data.dart';
import 'models.dart';

/// المحتوى الحي للتطبيق: يبدأ بالبيانات المدمجة (fallback) وبعدين
/// ContentService بيستبدله بمحتوى Supabase المنشور من الداشبورد.
/// أي تعديل في الداشبورد يظهر في التطبيق عند فتحه من جديد.
class AppContent {
  const AppContent._();

  static List<HeroSlide> heroSlides = kHeroSlides;
  static List<AgencyService> services = kServices;
  static List<Department> departments = kDepartments;
  static List<PricingTier> pricingTiers = kPricingTiers;
  static List<FaqItem> pricingFaq = kPricingFaq;
  static List<Brand> brands = kBrands;

  /// نصوص أقسام الصفحات من page_sections بمفتاح section_key.
  static Map<String, PageSection> sections = <String, PageSection>{};

  /// إعدادات الموقع من site_settings (واتساب، سوشيال، نصوص تواصل...).
  static Map<String, String> settings = <String, String>{};

  /// true لو آخر تحميل جاب محتوى فعلي من قاعدة البيانات.
  static bool loadedFromRemote = false;

  /// بيزيد بعد كل تحميل ناجح عشان الشاشات تعيد البناء بالمحتوى الجديد.
  static final ValueNotifier<int> version = ValueNotifier<int>(0);

  static PageSection? section(String key) => sections[key];

  static String? setting(String key) {
    final value = settings[key]?.trim();
    return (value == null || value.isEmpty) ? null : value;
  }

  static Brand? brandBySlug(String slug) {
    for (final brand in brands) {
      if (brand.slug == slug) return brand;
    }
    return null;
  }
}
