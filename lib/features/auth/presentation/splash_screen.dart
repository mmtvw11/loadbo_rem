import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import 'auth_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({required this.onLanguageChanged, super.key});

  final ValueChanged<Locale> onLanguageChanged;

  Future<void> _selectLanguage(BuildContext context) async {
    final strings = AppStrings.of(context);

    final locale = await showModalBottomSheet<Locale>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(strings.chooseLanguage),
              leading: const Icon(Icons.language),
            ),
            _languageTile(context, const Locale('en'), 'English'),
            _languageTile(context, const Locale('ru'), 'Русский'),
            _languageTile(context, const Locale('ky'), 'Кыргызча'),
            _languageTile(context, const Locale('uz'), 'O‘zbekcha'),
          ],
        ),
      ),
    );

    if (locale != null) onLanguageChanged(locale);
  }

  Widget _languageTile(BuildContext context, Locale locale, String title) {
    return ListTile(
      title: Text(title),
      onTap: () => Navigator.pop(context, locale),
    );
  }

  void _openAuth(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const AuthScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/splash_background.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF1769D2), Color(0xFF101827)],
                ),
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x44101827),
                  Color(0x22101827),
                  Color(0xDD101827),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      tooltip: strings.chooseLanguage,
                      onPressed: () => _selectLanguage(context),
                      icon: const Icon(Icons.language, color: Colors.white),
                    ),
                  ),
                  const Spacer(),
                  Image.asset(
                    'assets/images/loadboard_truck.png',
                    width: 150,
                    height: 100,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.local_shipping_rounded,
                      size: 90,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    strings.appName,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    strings.tagline,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: Colors.white),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => _openAuth(context),
                      style: FilledButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(strings.start),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _openAuth(context),
                    child: Text(
                      strings.signIn,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
