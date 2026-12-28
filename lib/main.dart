import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/app_config.dart';
import 'services/content_service.dart';
import 'screens/root_shell.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // محتوى الداشبورد من Supabase؛ لو الشبكة بطيئة/واقعة التطبيق
  // بيفتح بالبيانات المدمجة على طول من غير ما يستنى.
  try {
    await ContentService()
        .loadRemoteContent()
        .timeout(const Duration(seconds: 7));
  } catch (_) {
    // fallback مدمج جاهز في AppContent.
  }
  runApp(const MasrykooApp());
}

class MasrykooApp extends StatelessWidget {
  const MasrykooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.companyNameAr,
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const RootShell(),
    );
  }
}
