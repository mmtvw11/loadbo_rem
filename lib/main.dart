import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();
  final savedTheme = preferences.getString('theme_mode');
  final savedLanguage = preferences.getString('language_code');

  final initialLocale = Locale(
    const {'en', 'ru', 'ky', 'uz'}.contains(savedLanguage)
        ? savedLanguage!
        : 'ru',
  );

  runApp(
    LoadBoardApp(
      preferences: preferences,
      initialThemeMode:
          savedTheme == 'dark' ? ThemeMode.dark : ThemeMode.light,
      initialLocale: initialLocale,
    ),
  );
}


