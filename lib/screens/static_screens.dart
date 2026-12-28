import 'package:flutter/material.dart';

import '../data/app_config.dart';
import '../data/app_content.dart';
import '../widgets/common.dart';

/// صفحات هيكلية من الموقع الحالي — النصوص القانونية النهائية لسه محتاجة اعتماد،
/// فلا نضيف أي نص قانوني مختلق.
class StaticInfoScreen extends StatelessWidget {
  const StaticInfoScreen({
    super.key,
    required this.title,
    required this.summary,
    required this.body,
  });

  final String title;
  final String summary;
  final String body;

  @override
  Widget build(BuildContext context) {
    return CosmicScaffold(
      title: title,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          Reveal(
            child: GradientText(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          const SizedBox(height: 12),
          Text(summary, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          Text(body, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 20),
          const NoticeBanner(
            text: 'المحتوى ده هيكلي حاليًا وينتظر النص المعتمد قبل النشر النهائي.',
          ),
        ],
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CosmicScaffold(
      title: 'عن مصريكو ميديا',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          Reveal(
            child: GradientText(
              'مين هي مصريكو ميديا؟',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'فريق إبداعي ورقمي متكامل.. الإبداع البشري مدعوم بالذكاء الاصطناعي.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              Chip(label: Text(AppConfig.foundingLabelAr)),
              Chip(label: Text('العنوان: ${AppConfig.locationAr}')),
            ],
          ),
          const SizedBox(height: 16),
          for (final paragraph in const <String>[
            'إحنا فريق مصريكو ميديا، وهدفنا إننا نخلي البراند بتاعك مختلف، معروف، وليه مكان قوي وسط المنافسين.',
            'بنبدأ معاك من فهم طبيعة شغلك والجمهور اللي بتستهدفه، وبعدها بنشتغل على بناء حضور رقمي يعبر عن هوية البراند ويخليه قريب من عملائه.',
            'من صناعة المحتوى والتصميم، لإدارة السوشيال ميديا والإعلانات الممولة، بنشتغل على كل تفصيلة تساعد البراند بتاعك ينتشر ويكبر.',
            'لكن بالنسبة لنا، النجاح مش مجرد أرقام مشاهدات أو متابعين أكتر؛ النجاح الحقيقي إن الأرقام دي تتحول لاهتمام، وثقة، وعملاء، ومبيعات.',
          ]) ...[
            Text(paragraph, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
          ],
          const Reveal(
            child: GlowingGlassBar(
              text:
                  'مصريكو ميديا.. مش بنشتغل على ظهور البراند بس، بنشتغل على تأثيره ونتيجته.',
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'تابعنا'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final name in AppConfig.comingSoonSocial)
                Chip(
                  avatar: const Icon(Icons.schedule, size: 17),
                  label: Text('$name — قريبًا'),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'روابط حسابات السوشيال لسه قيد الإضافة، فهي معروضة كمعطلة ومش روابط شغالة.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final section = AppContent.section('privacy_policy');
    return StaticInfoScreen(
      title: section?.title.isNotEmpty == true ? section!.title : 'سياسة الخصوصية',
      summary: section?.subtitle.isNotEmpty == true
          ? section!.subtitle
          : 'صفحة هيكلية لسياسة الخصوصية وحماية بيانات الزوار والشركاء.',
      body: section?.body.isNotEmpty == true
          ? section!.body
          : 'تم حجز هذا المسار ضمن البنية الأساسية للموقع لاستيعاب النص القانوني المعتمد لسياسة الخصوصية.',
    );
  }
}

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final section = AppContent.section('terms_conditions');
    return StaticInfoScreen(
      title: section?.title.isNotEmpty == true ? section!.title : 'الشروط والأحكام',
      summary: section?.subtitle.isNotEmpty == true
          ? section!.subtitle
          : 'صفحة هيكلية للشروط والأحكام المنظمة لاستخدام منصة مصريكو ميديا.',
      body: section?.body.isNotEmpty == true
          ? section!.body
          : 'تم حجز هذا المسار ضمن البنية الأساسية للموقع لاستيعاب البنود القانونية المعتمدة في مرحلة المحتوى.',
    );
  }
}

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CosmicScaffold(
      title: 'الصفحة غير موجودة',
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64),
            const SizedBox(height: 16),
            Text(
              'الصفحة غير موجودة (404)',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              'المسار المطلوب غير متاح أو تم نقله. يمكنك العودة إلى الصفحة الرئيسية أو تصفح دليل الشركاء.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
              child: const Text('العودة للرئيسية'),
            ),
          ],
        ),
      ),
    );
  }
}
