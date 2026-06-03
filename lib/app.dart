import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pesan_code/core/constants/theme.dart';
import 'package:pesan_code/features/onboarding/presentation/onboarding_screen.dart';
import 'package:pesan_code/features/projects/presentation/project_list_screen.dart';

class PesanCodeApp extends StatelessWidget {
  const PesanCodeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pesan Code',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('id'),
        Locale('en'),
      ],
      home: const InitialScreenSelector(),
    );
  }
}

class InitialScreenSelector extends ConsumerStatefulWidget {
  const InitialScreenSelector({super.key});

  @override
  ConsumerState<InitialScreenSelector> createState() => _InitialScreenSelectorState();
}

class _InitialScreenSelectorState extends ConsumerState<InitialScreenSelector> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkOnboardingStatus(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        
        if (snapshot.data == true) {
          return const ProjectListScreen();
        } else {
          return const OnboardingScreen();
        }
      },
    );
  }

  Future<bool> _checkOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('onboarding_completed') ?? false;
  }
}
