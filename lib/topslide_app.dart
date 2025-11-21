import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:topic_slide_ai/global/global.dart';
import 'package:topic_slide_ai/providers/auth_provider.dart';
import 'package:topic_slide_ai/routes/app_routes.dart';
import 'config/theme/app_theme.dart';
import 'providers/theme_provider.dart';

// topslide_app.dart
class TopSlideApp extends StatelessWidget {
  const TopSlideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        // ... other providers
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'Topic Slide AI',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode, // This enables dark mode
            navigatorKey: Global.navigatorKey,
            onGenerateRoute: AppRoutes.onGenerateRoute,
            initialRoute: '/',
          );
        },
      ),
    );
  }
}