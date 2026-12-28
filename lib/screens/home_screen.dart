import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../data/app_content.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'brand_detail_screen.dart';

/// الرئيسية بنفس ترتيب HomePage في الموقع:
/// هيرو سلايدر ← ملف البراند ← عن الوكالة ← الخدمات ← شركاء النجاح ← CTA أخير.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onOpenServices,
    required this.onOpenPartners,
    required this.onOpenPricing,
    required this.onOpenContact,
  });

  final VoidCallback onOpenServices;
  final VoidCallback onOpenPartners;
  final VoidCallback onOpenPricing;
  final VoidCallback onOpenContact;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _heroIndex = 0;
  Timer? _autoplay;

  @override
  void initState() {
    super.initState();
    _startAutoplay();
  }

  void _startAutoplay() {
    _autoplay?.cancel();
    // نفس AUTOPLAY_INTERVAL_MS = 5000 في HeroSliderSection
    _autoplay = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      setState(() => _heroIndex = (_heroIndex + 1) % AppContent.heroSlides.length);
    });
  }

  void _goToSlide(int index) {
    setState(() => _heroIndex = index);
    _startAutoplay();
  }

  @override
  void dispose() {
    _autoplay?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
      children: [
        _buildHero(context),
        const SizedBox(height: 18),
        const Reveal(
          child: GlowingGlassBar(
            text: 'مصريكو ميديا.. مش بنشتغل على ظهور البراند بس، بنشتغل على تأثيره ونتيجته.',
          ),
        ),
        const SizedBox(height: 16),
        Reveal(delayMs: 80, child: _buildStats(context)),
        SectionHeader(
          title: AppContent.section('home_about')?.title ?? 'مين هي مصريكو ميديا؟',
          subtitle: AppContent.section('home_brand_identity')?.body ??
              'شركة متخصصة في إدارة السوشيال ميديا والتسويق الرقمي والتصميم الإبداعي، بنقدم حلول متكاملة لصناعة المحتوى، وخدمات الذكاء الاصطناعي، وتصميم وتطوير المواقع الإلكترونية وتطبيقات الموبايل.',
        ),
        Reveal(
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              Chip(label: Text('إدارة السوشيال ميديا')),
              Chip(label: Text('التصميم الرقمي')),
              Chip(label: Text('التسويق الرقمي')),
              Chip(label: Text('حلول الذكاء الاصطناعي')),
              Chip(label: Text('تطوير المواقع')),
              Chip(label: Text('تطبيقات الموبايل')),
            ],
          ),
        ),
        const SectionHeader(
          title: 'خدماتنا',
          subtitle: 'كل اللي براندك محتاجه.. في مكان واحد',
        ),
        SizedBox(
          height: 132,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: AppContent.services.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final service = AppContent.services[index];
              final accent = colorFromHex(service.accentHex);
              return Reveal(
                delayMs: index * 60,
                child: SizedBox(
                  width: 168,
                  child: GlassCard(
                    accent: accent,
                    onTap: widget.onOpenServices,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              colors: [
                                accent.withValues(alpha: 0.35),
                                AppColors.blue.withValues(alpha: 0.35),
                              ],
                            ),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.6),
                            ),
                          ),
                          child: Icon(
                            service.isAi
                                ? Icons.psychology_outlined
                                : Icons.auto_awesome,
                            color: accent,
                            size: 20,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          service.titleShort,
                          style: Theme.of(context).textTheme.titleMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        SectionHeader(
          title: AppContent.section('home_departments_header')?.title ??
              'أقسام الإبداع',
          subtitle: '${AppContent.departments.length} قسم متخصص تحت سقف واحد',
        ),
        SizedBox(
          height: 132,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: AppContent.departments.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final department = AppContent.departments[index];
              final accent = colorFromHex(department.accentHex);
              return SizedBox(
                width: 190,
                child: GlassCard(
                  accent: accent,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.groups_outlined, color: accent, size: 22),
                      const Spacer(),
                      Text(
                        department.titleShortAr,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        department.description,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SectionHeader(
          title: 'شركاء النجاح',
          subtitle: '${AppContent.brands.length} براند تحت إدارة مصريكو ميديا',
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: AppContent.brands.length < 6 ? AppContent.brands.length : 6,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final brand = AppContent.brands[index];
            return Reveal(
              delayMs: (index % 2) * 90,
              child: BrandCard(
                brand: brand,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => BrandDetailScreen(brand: brand),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        PressableScale(
          child: OutlinedButton(
            onPressed: widget.onOpenPartners,
            child: const Text('استعراض كل الشركاء'),
          ),
        ),
        const SizedBox(height: 26),
        Reveal(child: _buildFinalCta(context)),
      ],
    );
  }

  Widget _buildHero(BuildContext context) {
    final slide = AppContent.heroSlides[_heroIndex];
    final accent = colorFromHex(slide.accentHex);
    return GestureDetector(
      // سحب السلايدر يدويًا زي معاينة HTML (RTL: السحب لليمين = التالي).
      onHorizontalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity.abs() < 120) return;
        final delta = velocity > 0 ? 1 : -1;
        _goToSlide(
          (_heroIndex + delta) % AppContent.heroSlides.length,
        );
      },
      child: GlassCard(
      accent: accent,
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // انتقال AnimatePresence: fade + scale 1.03 → 1 خلال 0.75 ثانية
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 750),
            switchInCurve: kSiteEase,
            switchOutCurve: kSiteEase,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween(begin: 1.03, end: 1.0).animate(animation),
                child: child,
              ),
            ),
            child: Stack(
              key: ValueKey('hero-image-$_heroIndex'),
              children: [
                AssetImageWithFallback(
                  assetPath: slide.mobileImage ?? slide.image,
                  fallbackLabel: 'مصريكو',
                  accentHex: slide.accentHex,
                  height: 190,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.navy.withValues(alpha: 0.75),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              switchInCurve: kSiteEase,
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween(
                    begin: const Offset(0, 0.06),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              ),
              child: Column(
                key: ValueKey('hero-text-$_heroIndex'),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    slide.tag,
                    style: AppFonts.hook(TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    )),
                  )
                      .animate()
                      .fadeIn(duration: 450.ms, curve: kSiteEase)
                      .slideY(begin: 0.4, end: 0, duration: 450.ms, curve: kSiteEase),
                  const SizedBox(height: 8),
                  GradientText(
                    slide.headline,
                    style: Theme.of(context).textTheme.headlineMedium,
                  )
                      .animate()
                      .fadeIn(duration: 550.ms, delay: 90.ms, curve: kSiteEase)
                      .slideY(
                        begin: 0.25,
                        end: 0,
                        duration: 550.ms,
                        delay: 90.ms,
                        curve: kSiteEase,
                      ),
                  const SizedBox(height: 10),
                  Text(
                    slide.supportingText,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  )
                      .animate()
                      .fadeIn(duration: 550.ms, delay: 180.ms, curve: kSiteEase)
                      .slideY(
                        begin: 0.25,
                        end: 0,
                        duration: 550.ms,
                        delay: 180.ms,
                        curve: kSiteEase,
                      ),
                  const SizedBox(height: 16),
                  PressableScale(
                    child: FilledButton.icon(
                      onPressed: _heroIndex == 2
                          ? widget.onOpenContact
                          : widget.onOpenServices,
                      icon: const Icon(Icons.arrow_back, size: 18),
                      label: Text(slide.ctaLabel),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 550.ms, delay: 270.ms, curve: kSiteEase),
                ],
              ),
            ),
          ),
          // مؤشرات السلايدر المتمددة زي معاينة HTML المعتمدة.
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
            child: AnimatedSmoothIndicator(
              activeIndex: _heroIndex,
              count: AppContent.heroSlides.length,
              onDotClicked: _goToSlide,
              effect: ExpandingDotsEffect(
                dotHeight: 5,
                dotWidth: 22,
                expansionFactor: 1.8,
                spacing: 6,
                activeDotColor: AppColors.sky,
                dotColor: Colors.white.withValues(alpha: 0.3),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  /// أرقام حقيقية من البيانات بس: 22 شريك، 11 خدمة، 3 باقات.
  Widget _buildStats(BuildContext context) {
    final stats = <(int, String)>[
      (AppContent.brands.length, 'شريك نجاح'),
      (AppContent.services.length, 'خدمة متكاملة'),
      (AppContent.pricingTiers.length, 'باقات مرنة'),
    ];
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Row(
        children: [
          for (var i = 0; i < stats.length; i++) ...[
            Expanded(
              child: Column(
                children: [
                  AnimatedCounter(
                    value: stats[i].$1,
                    style: AppFonts.display(const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: AppColors.sky,
                    )),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    stats[i].$2,
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            if (i < stats.length - 1)
              Container(
                width: 1,
                height: 44,
                color: AppColors.lightBlue.withValues(alpha: 0.2),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildFinalCta(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: AppColors.brandSheen,
        border: Border.all(color: AppColors.sky.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: AppColors.blue.withValues(alpha: 0.45),
            blurRadius: 36,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(
            'جاهز تخلي براندك يظهر بالشكل اللي يستحقه؟',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          Text(
            'اختر الخطة المناسبة لبراندك أو احجز استشارة مجانية مع فريق مصريكو ميديا لتحديد أنسب مسار لنموك الرقمي.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: PressableScale(
                  child: FilledButton(
                    onPressed: widget.onOpenPricing,
                    child: const Text('خطط الأسعار'),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PressableScale(
                  child: OutlinedButton(
                    onPressed: widget.onOpenContact,
                    child: const Text('استشارة مجانية'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
