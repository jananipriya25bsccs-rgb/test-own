import 'package:flutter/material.dart';

import '../screens/profile_settings_screen.dart';
import '../screens/welcome_screen.dart';
import 'app_routes.dart';
import 'responsive_shell.dart';

/// Centralized route generator for M1 navigation.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.welcome:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const WelcomeScreen(),
        );
      case AppRoutes.profileSettings:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ProfileSettingsScreen(),
        );
      case AppRoutes.home:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ResponsiveShell(),
        );
    }
  }
}
