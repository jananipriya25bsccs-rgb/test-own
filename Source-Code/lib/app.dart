import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'navigation/app_router.dart';
import 'navigation/responsive_shell.dart';
import 'screens/welcome_screen.dart';
import 'state/app_state.dart';
import 'themes/app_theme.dart';

/// Root widget wiring Material 3 Light/Dark themes and offline [AppState].
class TinyAuthorsApp extends StatelessWidget {
  const TinyAuthorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return MaterialApp(
      title: 'TinyAuthors',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: appState.themeMode,
      onGenerateRoute: AppRouter.onGenerateRoute,
      home: appState.user.hasCompletedWelcome
          ? const ResponsiveShell()
          : const WelcomeScreen(),
    );
  }
}
