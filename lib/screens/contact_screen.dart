import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/app_config.dart';
import '../data/contact_logic.dart';
import '../data/app_content.dart';
import '../data/content_data.dart';
import '../services/content_service.dart';
import '../widgets/common.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key, this.topicLabel});

  final String? topicLabel;

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _brandName = TextEditingController();
  final TextEditingController _activityType = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final Set<String> _platforms = <String>{};
  Map<String, String> _errors = <String, String>{};
  ContactFormData? _summary;

  @override
  void dispose() {
    _name.dispose();
    _brandName.dispose();
    _activityType.dispose();
    _location.dispose();
    _phone.dispose();
    super.dispose();
  }

  ContactFormData get _values => ContactFormData(
        name: _name.text,
        brandName: _brandName.text,
        activityType: _activityType.text,
        platforms: _platforms.toList(),
        location: _location.text,
        phone: _phone.text,
      );

  void _validateAndShowSummary() {
    final values = _values;
    final errors = validateContactForm(values);
    setState(() {
      _errors = errors;
      _summary = errors.isEmpty ? values : null;
    });
    if (errors.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('راجع الحقول المعلّمة وحاول تاني.')),
      );
    }
  }

  bool _savingLead = false;

  Future<void> _openWhatsApp() async {
    final summary = _summary;
    if (summary == null || _savingLead) return;
    setState(() => _savingLead = true);
    // نفس سلوك الموقع: الطلب يتحفظ في leads الأول (source=app)،
    // ولو الحفظ فشل واتساب بيفتح برضه عشان العميل ما يضيعش.
    await ContentService().saveLead(summary, topicLabel: widget.topicLabel);
    if (!mounted) return;
    setState(() => _savingLead = false);
    final uri = buildWhatsAppUri(summary, topicLabel: widget.topicLabel);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!mounted) return;
    if (!launched) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر فتح واتساب على هذا الجهاز.')),
      );
    }
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String errorKey,
    String? hint,
    TextInputType? keyboardType,
    int? maxLength,
    List<TextInputFormatter>? formatters,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLength: maxLength,
        inputFormatters: formatters,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          errorText: _errors[errorKey],
          counterText: '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final summary = _summary;
    return CosmicScaffold(
      title: 'تواصل معنا',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          SectionHeader(
            title: AppContent.section('contact_page')?.title ??
                AppContent.setting('contact_heading') ??
                'سجّل بيانات براندك للتواصل',
            subtitle: AppContent.section('contact_page')?.subtitle ??
                AppContent.setting('contact_subtitle') ??
                'شاركنا تفاصيل مشروعك في خطوة واحدة، وفريق مصريكو ميديا هيتواصل معاك بخطة مناسبة لطبيعة نشاطك ومنصاتك.',
          ),
          if (widget.topicLabel != null) ...[
            Chip(label: Text('الاهتمام: ${widget.topicLabel}')),
            const SizedBox(height: 14),
          ],
          if (AppConfig.contactNumberIsPlaceholder) ...[
            const NoticeBanner(
              text:
                  'رقم التواصل الحالي (${AppConfig.phoneDisplay}) رقم تجريبي من الموقع ويحتاج تأكيدًا قبل الاستخدام الفعلي.',
            ),
            const SizedBox(height: 16),
          ],
          _field(controller: _name, label: 'الاسم', errorKey: 'name', maxLength: 80),
          _field(
            controller: _brandName,
            label: 'اسم البراند أو المشروع',
            errorKey: 'brandName',
            maxLength: 80,
          ),
          _field(
            controller: _activityType,
            label: 'نوع النشاط',
            errorKey: 'activityType',
            hint: kActivitySuggestions.join('، '),
            maxLength: 80,
          ),
          Text('المنصات الحالية', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final platform in kPlatformOptions)
                FilterChip(
                  label: Text(platform),
                  selected: _platforms.contains(platform),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _platforms.add(platform);
                      } else {
                        _platforms.remove(platform);
                      }
                    });
                  },
                ),
            ],
          ),
          if (_errors['platforms'] != null) ...[
            const SizedBox(height: 6),
            Text(
              _errors['platforms']!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 14),
          _field(
            controller: _location,
            label: 'مكان أو محافظة البراند',
            errorKey: 'location',
            maxLength: 100,
          ),
          _field(
            controller: _phone,
            label: 'رقم الموبايل',
            errorKey: 'phone',
            hint: AppConfig.phoneDisplay,
            keyboardType: TextInputType.phone,
            maxLength: 24,
            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9+\s\-().]'))],
          ),
          FilledButton(
            onPressed: _validateAndShowSummary,
            child: const Text('مراجعة البيانات'),
          ),
          if (summary != null) ...[
            const SizedBox(height: 20),
            Reveal(
              child: GlassCard(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ملخص بياناتك', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 12),
                    Text(buildWhatsAppMessage(summary, topicLabel: widget.topicLabel)),
                    const SizedBox(height: 14),
                    Text(
                      'لسه ما اتبعتش حاجة. دوس الزر اللي تحت عشان تفتح واتساب بالرسالة الجاهزة وتبعتها بنفسك.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _openWhatsApp,
                        icon: const Icon(Icons.chat),
                        label: Text(_savingLead ? 'بنحفظ طلبك...' : 'فتح واتساب بالرسالة'),
                      ),
                    ),
                  ],
                ),
              ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
