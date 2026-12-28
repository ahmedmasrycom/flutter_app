// عناصر زجاجية ونصوص متدرجة.
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/app_theme.dart';
import 'motion_widgets.dart';

class GradientText extends StatelessWidget {
  const GradientText(this.text, {super.key, this.style, this.textAlign});

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          AppColors.heroTextGradient.createShader(bounds),
      child: Text(
        text,
        textAlign: textAlign,
        style: (style ?? Theme.of(context).textTheme.headlineMedium)
            ?.copyWith(color: Colors.white),
      ),
    );
  }
}

/// كارت زجاجي متوهج زي partner-brand-card: سطح شفاف + blur + حد سماوي
/// وتوهج عند اللمس/التمرير.
class GlassCard extends StatefulWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.onTap,
    this.accent,
    this.radius = 18,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final Color? accent;
  final double radius;

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent ?? AppColors.sky;
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: kSiteEase,
      transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.radius),
        color: AppColors.surfaceMuted.withValues(alpha: 0.82),
        border: Border.all(
          color: _hovered
              ? accent.withValues(alpha: 0.45)
              : Colors.white.withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
          if (_hovered)
            BoxShadow(
              color: accent.withValues(alpha: 0.32),
              blurRadius: 24,
              spreadRadius: -6,
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.radius),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(padding: widget.padding, child: widget.child),
        ),
      ),
    );
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: widget.onTap == null
          ? card
          : PressableScale(onTap: widget.onTap, child: card),
    );
  }
}

/// شريط زجاجي متوهج زي GlowingGlassBar: إطار تدرج دوّار + لمعة متحركة
/// + أيقونة نابضة + نص Alexandria عريض.
class GlowingGlassBar extends StatefulWidget {
  const GlowingGlassBar({super.key, required this.text, this.icon = Icons.auto_awesome});

  final String text;
  final IconData icon;

  @override
  State<GlowingGlassBar> createState() => _GlowingGlassBarState();
}

class _GlowingGlassBarState extends State<GlowingGlassBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.blue.withValues(alpha: 0.5),
            blurRadius: 34,
            offset: const Offset(0, 16),
          ),
          BoxShadow(
            color: AppColors.sky.withValues(alpha: 0.35),
            blurRadius: 24,
            spreadRadius: -6,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // إطار الشعاع الدوّار
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final angle = reduceMotion ? 0.0 : _controller.value * 6.28318;
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: SweepGradient(
                        startAngle: angle,
                        endAngle: angle + 6.28318,
                        colors: const [
                          AppColors.blue,
                          AppColors.sky,
                          Colors.white,
                          AppColors.lightBlue,
                          AppColors.blue,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  colors: [Color(0xFF071226), Color(0xFF10254A), Color(0xFF153466)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [
                          AppColors.sky.withValues(alpha: 0.3),
                          AppColors.blue.withValues(alpha: 0.3),
                        ],
                      ),
                      border: Border.all(
                        color: AppColors.sky.withValues(alpha: 0.65),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.sky.withValues(alpha: 0.5),
                          blurRadius: 18,
                          spreadRadius: -4,
                        ),
                      ],
                    ),
                    child: Icon(widget.icon, color: const Color(0xFF7DD3FC), size: 20)
                        .animate(
                          onPlay: (c) => reduceMotion ? c.stop() : c.repeat(reverse: true),
                        )
                        .scale(
                          begin: const Offset(1, 1),
                          end: const Offset(1.12, 1.12),
                          duration: 2100.ms,
                          curve: Curves.easeInOut,
                        ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.text,
                      style: AppFonts.display(const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.6,
                        color: Colors.white,
                      )),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

