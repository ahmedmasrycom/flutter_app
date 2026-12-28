// قائمة شركاء النجاح (البراندات الـ22) مع بحث فوري زي معاينة HTML المعتمدة،
// والضغط على براند بيفتح صفحته.
import 'package:flutter/material.dart';

import '../data/app_content.dart';
import '../widgets/common.dart';
import 'brand_detail_screen.dart';

class PartnersScreen extends StatefulWidget {
  const PartnersScreen({super.key});

  @override
  State<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends State<PartnersScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = _query.trim();
    final brands = query.isEmpty
        ? AppContent.brands
        : AppContent.brands
            .where(
              (brand) =>
                  brand.nameAr.contains(query) ||
                  brand.nameEn.toLowerCase().contains(query.toLowerCase()) ||
                  brand.categoryLabelAr.contains(query),
            )
            .toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        SectionHeader(
          title: 'شركاء النجاح',
          subtitle: '${AppContent.brands.length} براند في دليل شركاء مصريكو ميديا',
        ),
        TextField(
          onChanged: (value) => setState(() => _query = value),
          textInputAction: TextInputAction.search,
          decoration: const InputDecoration(
            hintText: 'ابحث عن براند...',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 14),
        if (brands.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Text(
              'مفيش براند مطابق لبحثك، جرّب كلمة تانية.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: brands.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final brand = brands[index];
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
      ],
    );
  }
}
