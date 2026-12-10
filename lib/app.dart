import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/localization/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/splash_screen.dart';

class LoadBoardApp extends StatefulWidget {
  const LoadBoardApp({
    required this.preferences,
    required this.initialThemeMode,
    required this.initialLocale,
    super.key,
  });

  final SharedPreferences preferences;
  final ThemeMode initialThemeMode;
  final Locale initialLocale;

  @override
  State<LoadBoardApp> createState() => _LoadBoardAppState();
}

class _LoadBoardAppState extends State<LoadBoardApp> {
  late Locale _locale = widget.initialLocale;

  Future<void> _changeLocale(Locale locale) async {
    setState(() => _locale = locale);
    await widget.preferences.setString('language_code', locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LoadBoard',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: AppStrings.supportedLocales,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: widget.initialThemeMode,
      home: SplashScreen(onLanguageChanged: _changeLocale),
    );
  }
}
