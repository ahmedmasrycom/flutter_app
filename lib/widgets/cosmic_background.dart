import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// خلفية Cosmic زي CosmicBackground.tsx في الموقع:
/// قاعدة كحلي عميقة + توهجات Nebula زرقاء/سماوية + شبكة تقنية خفيفة
/// + نجوم ثلاث طبقات بتلمع وتنجرف + شهب قطرية من وقت للتاني.
/// مرسومة بـCustomPainter واحد خفيف (بديل Canvas/Three.js) وبتحترم
/// إيقاف الأنيميشن في إعدادات الجهاز.
class CosmicBackground extends StatefulWidget {
  const CosmicBackground({super.key, required this.child});

  final Widget child;

  @override
  State<CosmicBackground> createState() => _CosmicBackgroundState();
}

class _CosmicBackgroundState extends State<CosmicBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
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
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -1),
              radius: 1.4,
              colors: [AppColors.surface, AppColors.navy],
              stops: [0, 0.72],
            ),
          ),
        ),
        // توهجات Nebula
        const _NebulaGlow(
          alignment: Alignment(0.85, -0.75),
          color: AppColors.sky,
          size: 340,
          alpha: 0.13,
        ),
        const _NebulaGlow(
          alignment: Alignment(-0.9, 0.7),
          color: AppColors.blue,
          size: 380,
          alpha: 0.15,
        ),
        const _NebulaGlow(
          alignment: Alignment(0.1, 0.1),
          color: AppColors.lightBlue,
          size: 300,
          alpha: 0.07,
        ),
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: _CosmicPainter(
                  progress: reduceMotion ? 0 : _controller.value,
                  animate: !reduceMotion,
                ),
                size: Size.infinite,
              );
            },
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _NebulaGlow extends StatelessWidget {
  const _NebulaGlow({
    required this.alignment,
    required this.color,
    required this.size,
    required this.alpha,
  });

  final Alignment alignment;
  final Color color;
  final double size;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                color.withValues(alpha: alpha),
                color.withValues(alpha: alpha * 0.4),
                Colors.transparent,
              ],
              stops: const [0, 0.45, 1],
            ),
          ),
        ),
      ),
    );
  }
}

class _Star {
  const _Star(this.x, this.y, this.radius, this.layer, this.phase, this.color);
  final double x;
  final double y;
  final double radius;
  final int layer;
  final double phase;
  final Color color;
}

class _CosmicPainter extends CustomPainter {
  _CosmicPainter({required this.progress, required this.animate});

  final double progress; // 0..1 خلال 60 ثانية
  final bool animate;

  static final List<_Star> _stars = _buildStars();

  static List<_Star> _buildStars() {
    final random = math.Random(103);
    const colors = [
      Color(0xFFE2EEFC),
      Color(0xFF93C5FD),
      AppColors.sky,
      AppColors.lightBlue,
      AppColors.cloudWhite,
    ];
    return List.generate(90, (i) {
      final layer = i < 50 ? 0 : (i < 78 ? 1 : 2);
      return _Star(
        random.nextDouble(),
        random.nextDouble(),
        layer == 0 ? 0.7 : (layer == 1 ? 1.15 : 1.7),
        layer,
        random.nextDouble() * math.pi * 2,
        colors[random.nextInt(colors.length)],
      );
    });
  }

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress * 60; // ثواني
    // شبكة تقنية خفيفة (futuristic-grid-bg)
    final gridPaint = Paint()
      ..color = const Color(0xFF94A3B8).withValues(alpha: 0.045)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 48) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 48) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final paint = Paint();
    for (final star in _stars) {
      final drift = animate ? (star.layer + 1) * 1.6 : 0.0;
      final dx = (star.x * size.width - t * drift) % size.width;
      final dy = (star.y * size.height + t * drift * 0.45) % size.height;
      final twinkle =
          animate ? 0.68 + 0.32 * math.sin(t * (0.7 + star.layer * 0.35) + star.phase) : 1.0;
      final baseAlpha = star.layer == 0 ? 0.32 : (star.layer == 1 ? 0.5 : 0.8);
      // هالة توهج للنجوم الساطعة
      if (star.layer == 2) {
        paint.color = star.color.withValues(alpha: 0.14 * twinkle);
        canvas.drawCircle(Offset(dx, dy), star.radius * 4.2, paint);
        // وميض صليبي رقيق
        paint
          ..color = star.color.withValues(alpha: 0.3 * twinkle)
          ..strokeWidth = 0.75;
        final arm = star.radius * 3.4;
        canvas.drawLine(Offset(dx - arm, dy), Offset(dx + arm, dy), paint);
        canvas.drawLine(Offset(dx, dy - arm), Offset(dx, dy + arm), paint);
      }
      paint.color = star.color.withValues(alpha: baseAlpha * twinkle);
      canvas.drawCircle(Offset(dx, dy), star.radius, paint);
    }

    // شهاب كل ~9 ثواني، بيتحرك قطريًا وبيختفي تدريجيًا
    if (animate) {
      final cycle = t % 9;
      if (cycle < 1.4) {
        final p = cycle / 1.4;
        final eased = p < 0.5 ? 4 * p * p * p : 1 - math.pow(-2 * p + 2, 3) / 2;
        final envelope = p < 0.18 ? p / 0.18 : (p > 0.68 ? (1 - p) / 0.32 : 1.0);
        final startX = size.width * 0.78;
        final startY = size.height * 0.1;
        final head = Offset(
          startX - size.width * 0.5 * eased,
          startY + size.height * 0.3 * eased,
        );
        final tail = head + Offset(size.width * 0.16, -size.height * 0.096);
        final gradient = LinearGradient(
          colors: [
            AppColors.sky.withValues(alpha: 0),
            AppColors.blue.withValues(alpha: 0.3 * envelope),
            AppColors.sky.withValues(alpha: 0.9 * envelope),
            AppColors.cloudWhite.withValues(alpha: envelope),
          ],
        );
        final rect = Rect.fromPoints(tail, head);
        paint
          ..shader = gradient.createShader(rect)
          ..strokeWidth = 1.8
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(tail, head, paint);
        paint.shader = null;
        paint.color = AppColors.cloudWhite.withValues(alpha: envelope);
        canvas.drawCircle(head, 1.8, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_CosmicPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.animate != animate;
}
