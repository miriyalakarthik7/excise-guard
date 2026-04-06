import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:excise_guard/theme/app_theme.dart';
import 'package:excise_guard/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const ExciseGuardApp());
}

class ExciseGuardApp extends StatefulWidget {
  const ExciseGuardApp({super.key});

  static void setLocale(BuildContext context, Locale newLocale) {
    _ExciseGuardAppState? state = context.findAncestorStateOfType<_ExciseGuardAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<ExciseGuardApp> createState() => _ExciseGuardAppState();
}

class _ExciseGuardAppState extends State<ExciseGuardApp> {
  Locale? _locale;

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Excise Guard',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''),
        Locale('te', ''),
      ],
      locale: _locale,
      home: const SplashScreen(),
    );
  }
}
