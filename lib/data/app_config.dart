/// إعدادات مركزية للتطبيق — من siteConfig.ts في مشروع الموقع.
class AppConfig {
  const AppConfig._();

  static const String companyNameAr = 'مصريكو ميديا';
  static const String companyNameEn = 'Masrykoo Media';
  static const String foundingLabelAr = 'تأسست عام 2023';
  static const String locationAr = '34 المهندسين';

  /// ⚠️ رقم تجريبي من الموقع الحالي — يحتاج تأكيد أحمد قبل أي استخدام إنتاجي.
  static const String phoneDisplay = '01000000000';
  static const String whatsappNumber = '201000000000';
  static const bool contactNumberIsPlaceholder = true;

  /// نفس مشروع Supabase بتاع الموقع والداشبورد — المحتوى المنشور والطلبات.
  static const String supabaseUrl =
      'https://eszmymsnyrdamonrtils.supabase.co';

  /// مفتاح publishable عام (نفس اللي في حزمة الموقع) — القراءة المنشورة
  /// وإدخال الطلبات بس بصلاحيات RLS، مش مفتاح سري.
  static const String supabaseAnonKey =
      'sb_publishable_HiFnRCyYlXBwIJsDt1Ol3A_wdKEFOqZ';

  /// الموقع الجديد — الصور النسبية ومساعد الماسكوت بييجوا منه.
  static const String siteUrl = 'https://masrykoo-website-chi.vercel.app';

  static const String whatsappGreetingLine =
      'أهلاً فريق مصريكو ميديا، حابب أبدأ تواصل بخصوص البراند:';

  /// روابط السوشيال في الموقع معلّمة «قريبًا» من غير روابط فعلية.
  static const List<String> comingSoonSocial = <String>[
    'Instagram',
    'Facebook',
    'TikTok',
    'YouTube',
  ];
}
