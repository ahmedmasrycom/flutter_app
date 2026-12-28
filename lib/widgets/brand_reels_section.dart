// قسم ريلز البراند في صفحة البراند.
//
// بيعرض الريلز المنشورة من الداشبورد (showcase_items / brand_profiles.reels)
// لو موجودة. ولو لسه مفيش ريلز منشورة، بيعرض 9 خانات واضحة مكتوب عليها
// إنها مستنية النشر من الداشبورد — الخانات دي مش ريلز حقيقية ومش بتتدعي كده.
import 'package:flutter/material.dart';

import '../data/models.dart';
import '../theme/app_theme.dart';
import 'media_widgets.dart';

/// عدد خانات الريلز لكل براند (نفس مواصفة الداشبورد: 9 ريلز لكل براند).
const int kBrandReelSlots = 9;

class BrandReelsSection extends StatelessWidget {
  const BrandReelsSection({super.key, required this.brand});

  final Brand brand;

  @override
  Widget build(BuildContext context) {
    final reels = brand.reels;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'ريلز البراند',
          subtitle: reels.isEmpty
              ? 'لسه مفيش ريلز منشورة للبراند ده — الخانات مستنية نشر ريلز البراند من الداشبورد'
              : '${reels.length} ريل منشور من الداشبورد',
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: reels.isEmpty ? kBrandReelSlots : reels.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.62,
          ),
          itemBuilder: (context, index) => reels.isEmpty
              ? _ReelPlaceholderSlot(
                  index: index,
                  accentHex: brand.accentHex,
                )
              : _ReelCard(reel: reels[index], accentHex: brand.accentHex),
        ),
      ],
    );
  }
}

/// خانة ريل فاضية لسه ما اتنشرتش — شكلها واضح إنها مكان محجوز مش ريل حقيقي.
class _ReelPlaceholderSlot extends StatelessWidget {
  const _ReelPlaceholderSlot({required this.index, required this.accentHex});

  final int index;
  final String accentHex;

  @override
  Widget build(BuildContext context) {
    final accent = colorFromHex(accentHex);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          colors: [
            AppColors.surface,
            accent.withValues(alpha: 0.35),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.smart_display_outlined,
            color: accent,
            size: 30,
          ),
          const SizedBox(height: 8),
          Text(
            'ريل ${index + 1}',
            style: Theme.of(context).textTheme.titleSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'مستني النشر من الداشبورد',
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}

/// كارت ريل منشور فعليًا من الداشبورد.
class _ReelCard extends StatelessWidget {
  const _ReelCard({required this.reel, required this.accentHex});

  final BrandReel reel;
  final String accentHex;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: AssetImageWithFallback(
                assetPath: reel.image,
                fallbackLabel: reel.title,
                accentHex: accentHex,
                height: 150,
              ),
            ),
            const Positioned(
              right: 6,
              bottom: 6,
              child: Icon(
                Icons.play_circle_fill,
                color: Colors.white,
                size: 24,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          reel.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (reel.views != null)
          Text(
            '${reel.views} مشاهدة',
            style: Theme.of(context).textTheme.bodySmall,
          ),
      ],
    );
  }
}
