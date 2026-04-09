import 'package:flutter/material.dart';

import 'package:flutter_template/src/features/home/presentation/pages/home_page.dart';
import 'package:flutter_template/src/features/profile/presentation/pages/profile_page.dart';

abstract final class AppRouter {
  static const String home = '/';
  static const String profile = '/profile';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute<void>(
          builder: (_) => const HomePage(),
          settings: settings,
        );
      case profile:
        return MaterialPageRoute<void>(
          builder: (_) => const ProfilePage(),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => const HomePage(),
          settings: settings,
        );
    }
  }
}
