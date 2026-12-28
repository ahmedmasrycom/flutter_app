import 'package:flutter/material.dart';
import '../data/app_content.dart';

import '../widgets/common.dart';
import 'brand_detail_screen.dart';

/// ملف الأعمال: بيانات الأداء الفعلية في الموقع غير مكتملة (قيم null)،
/// لذلك لا نعرض أي أرقام معاينة كأنها نتائج حقيقية.
class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key, required this.onOpenPartners});

  final VoidCallback onOpenPartners;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        const SectionHeader(
          title: 'ملف الأعمال',
          subtitle: 'أعمال وشركاء مصريكو ميديا',
        ),
        Reveal(
          child: GlassCard(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                const Icon(Icons.hourglass_empty, size: 52),
                const SizedBox(height: 14),
                Text(
                  'بانتظار البيانات المعتمدة',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'مؤشرات الأداء ونتائج الحملات الفعلية لسه غير مكتملة، فمش هنعرض أرقامًا تجريبية على إنها نتائج حقيقية. لما البيانات المعتمدة تجهز هتظهر هنا.',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          ),
        ),
        const SectionHeader(title: 'تصفح أعمال الشركاء'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 6,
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
        OutlinedButton(
          onPressed: onOpenPartners,
          child: const Text('كل شركاء النجاح'),
        ),
      ],
    );
  }
}
