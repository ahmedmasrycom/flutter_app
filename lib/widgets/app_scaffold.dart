// هيكل الصفحة والخلفية الكونية.
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'cosmic_background.dart';


/// Scaffold بخلفية Cosmic للصفحات المدفوعة (أسعار/تواصل/تفاصيل...).
class CosmicScaffold extends StatelessWidget {
  const CosmicScaffold({super.key, required this.title, required this.body});

  final String title;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(title),
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: const SizedBox.expand(),
          ),
        ),
      ),
      body: CosmicBackground(
        child: SafeArea(child: body),
      ),
    );
  }
}

/// ظهور تدريجي عند دخول العنصر الشاشة أثناء التمرير (whileInView في الموقع)،
