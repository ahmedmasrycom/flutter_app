import 'dart:ui' as ui;

import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/app_bottom_bar.dart';
import '../widgets/cosmic_background.dart';
import 'contact_screen.dart';
import 'home_screen.dart';
import 'mascot_chat_screen.dart';
import 'partners_screen.dart';
import 'portfolio_screen.dart';
import 'pricing_screen.dart';
import 'services_screen.dart';
import 'static_screens.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  void _goTo(int index) => setState(() => _index = index);

  void _push(Widget page) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 420),
        reverseTransitionDuration: const Duration(milliseconds: 320),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: const Cubic(0.22, 1, 0.36, 1),
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween(
                begin: const Offset(-0.06, 0.02),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ترتيب الصفحات مطابق للبار السفلي: رئيسية، براندات، خدمات، أعمال.
    final pages = <Widget>[
      HomeScreen(
        onOpenServices: () => _goTo(AppTab.services),
        onOpenPartners: () => _goTo(AppTab.brands),
        onOpenPricing: () => _push(const PricingScreen()),
        onOpenContact: () =>
            _push(const ContactScreen(topicLabel: 'استشارة مجانية')),
      ),
      const PartnersScreen(),
      ServicesScreen(onOpenContact: () => _push(const ContactScreen())),
      PortfolioScreen(onOpenPartners: () => _goTo(AppTab.brands)),
    ];
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: SvgPicture.asset(
                'assets/logo/logo.svg',
                width: 34,
                height: 34,
                fit: BoxFit.cover,
                placeholderBuilder: (context) => Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'م',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(AppConfig.companyNameAr),
          ],
        ),
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: const SizedBox.expand(),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'خطط الأسعار',
            icon: const Icon(Icons.sell_outlined),
            onPressed: () => _push(const PricingScreen()),
          ),
          IconButton(
            tooltip: 'تواصل معنا',
            icon: const Icon(Icons.chat_outlined),
            onPressed: () => _push(const ContactScreen()),
          ),
          PopupMenuButton<String>(
            tooltip: 'المزيد',
            color: AppColors.surface,
            onSelected: (value) {
              switch (value) {
                case 'pricing':
                  _push(const PricingScreen());
                case 'contact':
                  _push(const ContactScreen());
                case 'mascot':
                  _push(const MascotChatScreen());
                case 'about':
                  _push(const AboutScreen());
                case 'privacy':
                  _push(const PrivacyScreen());
                case 'terms':
                  _push(const TermsScreen());
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'pricing', child: Text('الباقات')),
              PopupMenuItem(value: 'contact', child: Text('تواصل معنا')),
              PopupMenuItem(value: 'mascot', child: Text('مساعد مصريكو الذكي')),
              PopupMenuItem(value: 'about', child: Text('من نحن')),
              PopupMenuItem(value: 'privacy', child: Text('سياسة الخصوصية')),
              PopupMenuItem(value: 'terms', child: Text('الشروط والأحكام')),
            ],
          ),
        ],
      ),
      body: CosmicBackground(
        child: SafeArea(
          bottom: false,
          child: PageTransitionSwitcher(
            duration: const Duration(milliseconds: 420),
            transitionBuilder: (child, primary, secondary) =>
                FadeThroughTransition(
              animation: primary,
              secondaryAnimation: secondary,
              fillColor: Colors.transparent,
              child: child,
            ),
            child: KeyedSubtree(
              key: ValueKey('tab-$_index'),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 84),
                child: pages[_index],
              ),
            ),
          ),
        ),
      ),
      // زر المساعد العائم بيطفو زي معاينة HTML.
      floatingActionButton: FloatingActionButton(
        tooltip: 'مساعد مصريكو الذكي',
        onPressed: () => _push(const MascotChatScreen()),
        child: const Icon(Icons.smart_toy_outlined),
      )
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .moveY(begin: 0, end: -7, duration: 1500.ms, curve: Curves.easeInOut),
      bottomNavigationBar: AppBottomBar(
        selectedIndex: _index,
        onTabSelected: _goTo,
        onConsultationTap: () =>
            _push(const ContactScreen(topicLabel: 'استشارة مجانية')),
      ),
    );
  }
}
