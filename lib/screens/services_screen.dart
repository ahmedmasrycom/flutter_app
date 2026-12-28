import 'package:flutter/material.dart';
import '../data/app_content.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/app_theme.dart';
import '../widgets/common.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key, required this.onOpenContact});

  final VoidCallback onOpenContact;

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final service = AppContent.services[_selectedIndex.clamp(0, AppContent.services.length - 1)];
    final accent = colorFromHex(service.accentHex);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        const SectionHeader(
          title: 'خدماتنا',
          subtitle:
              'إنت ركّز في شغلك.. وإحنا نهتم بوجودك على السوشيال ميديا. اختر خدمة لعرض تفاصيلها.',
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < AppContent.services.length; i++)
              ChoiceChip(
                label: Text(AppContent.services[i].titleShort),
                selected: _selectedIndex == i,
                onSelected: (selected) {
                  if (selected) setState(() => _selectedIndex = i);
                },
              ),
          ],
        ),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 320),
          switchInCurve: kSiteEase,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween(begin: const Offset(0, 0.05), end: Offset.zero)
                  .animate(animation),
              child: child,
            ),
          ),
          child: GlassCard(
          key: ValueKey('service-$_selectedIndex'),
          accent: accent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AssetImageWithFallback(
                assetPath: service.image,
                fallbackLabel: service.titleShort,
                accentHex: service.accentHex,
                height: 190,
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.subtitleEn,
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(service.title, style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 10),
                    Text(service.description, style: Theme.of(context).textTheme.bodyLarge),
                    const SizedBox(height: 16),
                    for (var h = 0; h < service.highlights.length; h++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check_circle, color: accent, size: 21)
                                .animate()
                                .fadeIn(
                                  duration: 400.ms,
                                  delay: (h * 80).ms,
                                  curve: kSiteEase,
                                )
                                .scale(
                                  begin: const Offset(0.6, 0.6),
                                  end: const Offset(1, 1),
                                  duration: 400.ms,
                                  delay: (h * 80).ms,
                                  curve: kSiteEase,
                                ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Text(
                                service.highlights[h],
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 8),
                    PressableScale(
                      onTap: widget.onOpenContact,
                      child: FilledButton(
                        onPressed: widget.onOpenContact,
                        child: const Text('اطلب الخدمة'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          ),
        ),
        const SizedBox(height: 18),
        const NoticeBanner(
          text:
              'الذكاء الاصطناعي جزء من فريق مصريكو ميديا في تطوير الأفكار وتسريع التنفيذ. جرّب مساعد مصريكو الذكي من زر المساعد واسأله عن الخدمات والباقات.',
        ),
      ],
    );
  }
}
