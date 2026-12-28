// صفحة براند واحد: الغلاف واللوجو والوصف والمنصات والأرقام وقسم الريلز.
import 'package:flutter/material.dart';

import '../data/app_content.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'static_screens.dart';

class BrandDetailScreen extends StatelessWidget {
  const BrandDetailScreen({super.key, required this.brand});

  final Brand brand;

  @override
  Widget build(BuildContext context) {
    final accent = colorFromHex(brand.accentHex);
    return CosmicScaffold(
      title: brand.nameAr,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          Reveal(
            child: GlassCard(
            accent: accent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AssetImageWithFallback(
                  assetPath: brand.coverImage,
                  fallbackLabel: brand.monogram,
                  accentHex: brand.accentHex,
                  height: 220,
                ),
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          BrandLogo(brand: brand, size: 62),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  brand.nameAr,
                                  style: Theme.of(context).textTheme.headlineSmall,
                                ),
                                Text(
                                  brand.nameEn,
                                  textDirection: TextDirection.ltr,
                                  style: TextStyle(color: accent, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Chip(label: Text(brand.categoryLabelAr)),
                      const SizedBox(height: 16),
                      Text(brand.summaryAr, style: Theme.of(context).textTheme.bodyLarge),
                      const SectionHeader(title: 'دور مصريكو ميديا'),
                      Text(brand.roleAr, style: Theme.of(context).textTheme.bodyLarge),
                    ],
                  ),
                ),
              ],
            ),
            ),
          ),
          if (brand.platforms.isNotEmpty) ...[
            const SectionHeader(title: 'منصات البراند'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final platform in brand.platforms)
                  Chip(
                    label: Text(platform.followers == null
                        ? platform.label
                        : '${platform.label} · ${platform.followers}'),
                  ),
              ],
            ),
          ],
          if (brand.stats.isNotEmpty) ...[
            const SectionHeader(title: 'أرقام البراند'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final stat in brand.stats)
                  Chip(label: Text('${stat.label}: ${stat.value}')),
              ],
            ),
          ],
          BrandReelsSection(brand: brand),
          const SizedBox(height: 16),
          if (brand.stats.isEmpty)
            const NoticeBanner(
              text:
                  'نتائج وأرقام أداء هذا الشريك غير معروضة هنا لأن البيانات الفعلية المعتمدة غير مكتملة بعد.',
            ),
        ],
      ),
    );
  }
}

/// فتح صفحة براند بالـslug، مع صفحة «غير موجود» للـslug غير المعروف.
Widget brandPageForSlug(String slug) {
  final brand = AppContent.brandBySlug(slug);
  if (brand == null) return const NotFoundScreen();
  return BrandDetailScreen(brand: brand);
}
