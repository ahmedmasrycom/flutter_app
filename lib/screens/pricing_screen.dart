import 'package:flutter/material.dart';
import '../data/app_content.dart';

import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'contact_screen.dart';

class PricingScreen extends StatelessWidget {
  const PricingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CosmicScaffold(
      title: 'خطط الأسعار',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          const SectionHeader(
            title: 'باقة تناسب كل براند',
            subtitle:
                'مش بنبيع خدمات.. بنبني شراكات. كل باقة مصممة عشان توصل لنتائج حقيقية تقدر تقيسها.',
          ),
          for (var t = 0; t < AppContent.pricingTiers.length; t++) ...[
            Reveal(
              delayMs: t * 110,
              child: GlassCard(
              accent: colorFromHex(AppContent.pricingTiers[t].accentHex),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppContent.pricingTiers[t].name,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                        if (AppContent.pricingTiers[t].badge != null)
                          Chip(
                            label: Text(AppContent.pricingTiers[t].badge!),
                            backgroundColor: AppColors.blue,
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(AppContent.pricingTiers[t].tagline, style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 14),
                    Text(
                      AppContent.pricingTiers[t].price,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: colorFromHex(AppContent.pricingTiers[t].accentHex),
                      ),
                    ),
                    Text(AppContent.pricingTiers[t].priceNote, style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 16),
                    for (final feature in AppContent.pricingTiers[t].features)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.check_circle,
                              size: 21,
                              color: feature.highlight
                                  ? colorFromHex(AppContent.pricingTiers[t].accentHex)
                                  : AppColors.textMuted,
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Text(
                                feature.text,
                                style: feature.highlight
                                    ? Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(fontWeight: FontWeight.w800)
                                    : Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: PressableScale(
                        child: FilledButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => ContactScreen(topicLabel: AppContent.pricingTiers[t].name),
                          ),
                        ),
                        child: Text(AppContent.pricingTiers[t].cta),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ),
            ),
            const SizedBox(height: 14),
          ],
          Reveal(
            child: GlassCard(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مش متأكد إيه اللي محتاجه؟',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'احجز استشارة مجانية مع فريقنا ونساعدك تختار الباقة المناسبة لبراندك وميزانيتك.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) =>
                            const ContactScreen(topicLabel: 'استشارة مجانية'),
                      ),
                    ),
                    child: const Text('احجز استشارة مجانية'),
                  ),
                ],
              ),
            ),
            ),
          ),
          const SectionHeader(title: 'أسئلة شائعة'),
          for (final faq in AppContent.pricingFaq)
            Reveal(
              child: Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ExpansionTile(
                title: Text(faq.question),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        faq.answer,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ],
              ),
              ),
            ),
        ],
      ),
    );
  }
}
