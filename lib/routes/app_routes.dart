import 'package:flutter/material.dart';
import 'package:topic_slide_ai/feature/auth/login_screen.dart';
import 'package:topic_slide_ai/feature/auth/signup_screen.dart';
import 'package:topic_slide_ai/feature/auth/splash_screen.dart';
import 'package:topic_slide_ai/feature/home/home_screen.dart';
import 'package:provider/provider.dart';
import '../providers/home_provider.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    print('Route: ${settings.name}');
    switch (settings.name) {
      case splash:
        return buildRoute(const SplashScreen());
      case login:
        return buildRoute(const LoginScreen());
      case signup:
        return buildRoute(const SignupScreen());
      case home:
        return MaterialPageRoute(
          builder: (_) =>
              ChangeNotifierProvider<HomeProvider>(
                create: (_) => HomeProvider(),
                child: const HomeScreen(),
              ),
        );
      default:
        return buildRoute(
          Scaffold(
            body: Center(
                child: Text('No route defined for \\${settings.name}')),
          ),
        );
    }
  }

  static MaterialPageRoute buildRoute(Widget screen,
      {RouteSettings? settings}) {
    return MaterialPageRoute(builder: (_) => screen, settings: settings);
  }
}
