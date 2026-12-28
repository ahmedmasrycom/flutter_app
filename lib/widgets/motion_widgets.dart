// حركات الظهور والضغط والعدّادات.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../theme/app_theme.dart';


/// منحنى الحركة الأساسي في الموقع: cubic-bezier(0.22, 1, 0.36, 1)
const Curve kSiteEase = Cubic(0.22, 1, 0.36, 1);

class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.delayMs = 0, this.dy = 18});

  final Widget child;
  final int delayMs;
  final double dy;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return VisibilityDetector(
      key: ValueKey('reveal-${identityHashCode(widget.child)}-${widget.key}'),
      onVisibilityChanged: (info) {
        if (!_visible && info.visibleFraction > 0.08 && mounted) {
          setState(() => _visible = true);
        }
      },
      child: widget.child
          .animate(target: _visible ? 1 : 0)
          .fadeIn(
            duration: 550.ms,
            delay: widget.delayMs.ms,
            curve: kSiteEase,
          )
          .slideY(
            begin: widget.dy / 400,
            end: 0,
            duration: 550.ms,
            delay: widget.delayMs.ms,
            curve: kSiteEase,
          ),
    );
  }
}

/// تأثير ضغط/hover زي whileHover scale 1.02 وwhileTap scale 0.96 في الموقع.
class PressableScale extends StatefulWidget {
  const PressableScale({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<PressableScale> {
  double _scale = 1;

  @override
  Widget build(BuildContext context) {
    final scaled = AnimatedScale(
          scale: _scale,
          duration: const Duration(milliseconds: 220),
          curve: kSiteEase,
          child: widget.child,
        );
    return MouseRegion(
      onEnter: (_) => setState(() => _scale = 1.02),
      onExit: (_) => setState(() => _scale = 1),
      child: widget.onTap == null
          ? Listener(
              onPointerDown: (_) => setState(() => _scale = 0.96),
              onPointerUp: (_) => setState(() => _scale = 1),
              onPointerCancel: (_) => setState(() => _scale = 1),
              child: scaled,
            )
          : GestureDetector(
              onTapDown: (_) => setState(() => _scale = 0.96),
              onTapCancel: () => setState(() => _scale = 1),
              onTapUp: (_) => setState(() => _scale = 1),
              onTap: () {
                HapticFeedback.selectionClick();
                widget.onTap?.call();
              },
              child: scaled,
            ),
    );
  }
}

/// عدّاد أرقام متحرك زي AnimatedNumber (spring) — للأرقام الحقيقية بس.
class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    this.suffix = '',
    this.style,
  });

  final int value;
  final String suffix;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Text('$value$suffix', style: style, textDirection: TextDirection.ltr);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: const Duration(milliseconds: 1400),
      curve: Curves.easeOutCubic,
      builder: (context, current, _) => Text(
        '${current.round()}$suffix',
        style: style,
        textDirection: TextDirection.ltr,
      ),
    );
  }
}


/// نقط كتابة متحركة للمساعد الذكي زي معاينة HTML.
class TypingDots extends StatelessWidget {
  const TypingDots({super.key});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return const Text('...', style: TextStyle(color: AppColors.sky));
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 3; i++)
          Container(
            width: 7,
            height: 7,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: const BoxDecoration(
              color: AppColors.sky,
              shape: BoxShape.circle,
            ),
          )
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .moveY(
                begin: 0,
                end: -4,
                duration: 420.ms,
                delay: (i * 140).ms,
                curve: Curves.easeInOut,
              )
              .fade(begin: 0.35, end: 1, duration: 420.ms, delay: (i * 140).ms),
      ],
    );
  }
}
