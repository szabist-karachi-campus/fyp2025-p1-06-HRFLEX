import 'package:flutter/material.dart';
import 'package:hrflex/screens/SplashScreen/splash_screen_view.dart';
import 'package:hrflex/screens/WelcomeScreen/welcome_view.dart';
import 'package:hrflex/screens/defaultScreen/default_view.dart';

class AppRoute {
  static Route onGeneratePageRoute(RouteSettings settings) {
    switch (settings.name) {
      case "/":
        return MaterialPageRoute(builder: (_) => const SplashScreenView());
      case "/home":
        return MaterialPageRoute(builder: (_) => const WelcomeView());
      default:
        return MaterialPageRoute(builder: (_) => const DefaultView());
    }
  }
}
