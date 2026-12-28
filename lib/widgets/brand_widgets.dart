// لوجو وكارت البراند.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/models.dart';
import '../theme/app_theme.dart';
import 'glass_widgets.dart';
import 'media_widgets.dart';

class MonogramAvatar extends StatelessWidget {
  const MonogramAvatar({super.key, required this.brand, this.size = 54});

  final Brand brand;
  final double size;

  @override
  Widget build(BuildContext context) {
    final accent = colorFromHex(brand.accentHex);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: [accent, AppColors.blue]),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.45),
            blurRadius: 16,
            spreadRadius: -4,
          ),
        ],
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(4),
      child: Text(
        brand.monogram,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: brand.monogram.length > 4 ? 11 : 15,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          height: 1.1,
        ),
      ),
    );
  }
}

/// لوجو الشريك الحقيقي SVG لو متوفر واتنسخ، وإلا المونوغرام الملون.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, required this.brand, this.size = 54});

  final Brand brand;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (!brand.hasLogo) return MonogramAvatar(brand: brand, size: size);
    final accent = colorFromHex(brand.accentHex);
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.cloudWhite,
        border: Border.all(color: accent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.4),
            blurRadius: 16,
            spreadRadius: -4,
          ),
        ],
      ),
      child: SvgPicture.asset(
        'assets/brands/${brand.slug}/logo.svg',
        fit: BoxFit.contain,
        placeholderBuilder: (context) =>
            MonogramAvatar(brand: brand, size: size * 0.76),
      ),
    );
  }
}

class BrandCard extends StatelessWidget {
  const BrandCard({super.key, required this.brand, required this.onTap});

  final Brand brand;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = colorFromHex(brand.accentHex);
    return GlassCard(
      accent: accent,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AssetImageWithFallback(
                assetPath: brand.coverImage,
                fallbackLabel: brand.monogram,
                accentHex: brand.accentHex,
                height: 104,
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColors.navy.withValues(alpha: 0.55),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BrandLogo(brand: brand, size: 46),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        brand.nameAr,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        brand.categoryLabelAr,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.navy.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.lightBlue.withValues(alpha: 0.28),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'شوف التفاصيل',
                    style: AppFonts.body(const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFE2E8F0),
                    )),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_back, size: 14, color: AppColors.sky),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
