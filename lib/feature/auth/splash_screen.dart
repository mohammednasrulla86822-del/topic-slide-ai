import 'package:flutter/material.dart';
import 'package:topic_slide_ai/routes/app_routes.dart';
import '../../config/theme/colors.dart';
import '../../routes/nav_manager.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
          Duration(milliseconds: 1000)); // Robust for web/signedIn edge
      if (!mounted) return;
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      debugPrint('Authenticated: ${authProvider.isAuthenticated}');
      if (authProvider.isAuthenticated) {
        NavManager.pushAndReplace(routeName: AppRoutes.home);
      } else {
        NavManager.pushAndReplace(routeName: AppRoutes.login);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'TopicSlide',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 38,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 44),
            SizedBox(
              width: 56,
              height: 56,
              child: CircularProgressIndicator(
                  strokeWidth: 5, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}