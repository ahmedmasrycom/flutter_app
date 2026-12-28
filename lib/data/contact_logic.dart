import 'app_config.dart';
import 'app_content.dart';
import 'content_data.dart';

class ContactFormData {
  const ContactFormData({
    required this.name,
    required this.brandName,
    required this.activityType,
    required this.platforms,
    required this.location,
    required this.phone,
  });

  final String name;
  final String brandName;
  final String activityType;
  final List<String> platforms;
  final String location;
  final String phone;
}

String sanitizeSingleLine(String value) {
  return value
      .replaceAll(RegExp(r'[\r\n\t\u0000-\u001F\u007F]+'), ' ')
      .replaceAll(RegExp(r'\s{2,}'), ' ')
      .trim();
}

String normalizePhone(String value) {
  return sanitizeSingleLine(value).replaceAll(RegExp(r'[\s\-().]+'), '');
}

/// نفس قواعد التحقق في ContactPage.tsx بالموقع.
Map<String, String> validateContactForm(ContactFormData values) {
  final errors = <String, String>{};
  final name = sanitizeSingleLine(values.name);
  final brandName = sanitizeSingleLine(values.brandName);
  final activityType = sanitizeSingleLine(values.activityType);
  final location = sanitizeSingleLine(values.location);
  final phone = normalizePhone(values.phone);

  if (name.length < 2 || name.length > 80) {
    errors['name'] = 'اكتب اسمك بشكل صحيح.';
  }
  if (brandName.length < 2 || brandName.length > 80) {
    errors['brandName'] = 'اكتب اسم البراند أو المشروع.';
  }
  if (activityType.length < 2 || activityType.length > 80) {
    errors['activityType'] = 'حدد نوع نشاط البراند.';
  }
  if (values.platforms.isEmpty) {
    errors['platforms'] = 'اختر منصة واحدة على الأقل أو اختر لسه بنبدأ.';
  }
  if (location.length < 2 || location.length > 100) {
    errors['location'] = 'اكتب مكان أو محافظة البراند.';
  }
  if (!RegExp(r'^\+?\d{10,15}$').hasMatch(phone)) {
    errors['phone'] = 'أدخل رقم موبايل صحيح للتواصل (10 إلى 15 رقماً).';
  }
  return errors;
}

String buildWhatsAppMessage(ContactFormData data, {String? topicLabel}) {
  final safePlatforms =
      data.platforms.where(kPlatformOptions.contains).toList();
  final lines = <String>[
    AppConfig.whatsappGreetingLine,
    if (topicLabel != null) '• الاهتمام: ${sanitizeSingleLine(topicLabel)}',
    '• الاسم: ${sanitizeSingleLine(data.name)}',
    '• اسم البراند: ${sanitizeSingleLine(data.brandName)}',
    '• نوع النشاط: ${sanitizeSingleLine(data.activityType)}',
    '• المنصات الحالية: ${safePlatforms.join('، ')}',
    '• مكان البراند: ${sanitizeSingleLine(data.location)}',
    '• رقم الموبايل: ${sanitizeSingleLine(data.phone)}',
  ];
  return lines.join('\n');
}

Uri buildWhatsAppUri(ContactFormData data, {String? topicLabel}) {
  final text = buildWhatsAppMessage(data, topicLabel: topicLabel);
  return Uri.parse(
    'https://wa.me/${AppContent.setting('whatsapp_number') ?? AppConfig.whatsappNumber}?text=${Uri.encodeComponent(text)}',
  );
}
