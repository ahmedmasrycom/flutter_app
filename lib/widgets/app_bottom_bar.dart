// البار السفلي للتطبيق بالترتيب اللي طلبه أحمد:
// 1) الرئيسية  2) البراندات  3) زرار واتساب في النص للاستشارة المجانية
// 4) الخدمات  5) الأعمال.
// الزرار الأوسط مش تبويب، بيفتح صفحة الاستشارة المجانية على طول.
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'motion_widgets.dart';
import 'whatsapp_icon.dart';

/// فهارس الصفحات الأربعة (من غير الزرار الأوسط).
abstract final class AppTab {
  static const int home = 0;
  static const int brands = 1;
  static const int services = 2;
  static const int portfolio = 3;
}

class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.onConsultationTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onConsultationTap;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.navy.withValues(alpha: 0.82),
            border: Border(
              top: BorderSide(
                color: AppColors.lightBlue.withValues(alpha: 0.22),
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              child: Row(
                children: [
                  _BarItem(
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home,
                    label: 'الرئيسية',
                    selected: selectedIndex == AppTab.home,
                    onTap: () => onTabSelected(AppTab.home),
                  ),
                  _BarItem(
                    icon: Icons.handshake_outlined,
                    selectedIcon: Icons.handshake,
                    label: 'البراندات',
                    selected: selectedIndex == AppTab.brands,
                    onTap: () => onTabSelected(AppTab.brands),
                  ),
                  _ConsultationButton(onTap: onConsultationTap),
                  _BarItem(
                    icon: Icons.design_services_outlined,
                    selectedIcon: Icons.design_services,
                    label: 'الخدمات',
                    selected: selectedIndex == AppTab.services,
                    onTap: () => onTabSelected(AppTab.services),
                  ),
                  _BarItem(
                    icon: Icons.work_outline,
                    selectedIcon: Icons.work,
                    label: 'الأعمال',
                    selected: selectedIndex == AppTab.portfolio,
                    onTap: () => onTabSelected(AppTab.portfolio),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BarItem extends StatelessWidget {
  const _BarItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.sky : const Color(0xFFCBD5E1);
    return Expanded(
      child: PressableScale(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: selected
                ? AppColors.blue.withValues(alpha: 0.28)
                : Colors.transparent,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(selected ? selectedIcon : icon, color: color, size: 24),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// زرار واتساب الأوسط البارز — بيفتح صفحة الاستشارة المجانية.
class _ConsultationButton extends StatelessWidget {
  const _ConsultationButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PressableScale(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.translate(
              offset: const Offset(0, -14),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF25D366), Color(0xFF128C7E)],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.85),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF25D366).withValues(alpha: 0.55),
                      blurRadius: 20,
                      spreadRadius: -2,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const WhatsappIcon(size: 30),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -10),
              child: const Text(
                'استشارة مجانية',
                style: TextStyle(
                  color: Color(0xFF4ADE80),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
