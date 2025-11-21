import 'package:flutter/material.dart';
import 'package:topic_slide_ai/topslide_app.dart';
import 'global/global.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Global.init();

  runApp(TopSlideApp());
      // MaterialApp(
      //   title: 'Topic Slide AI',
      //   home: SplashScreen(),
      //   routes: {
      //     '/login': (context) => LoginScreen(),
      //     '/signup': (context) => SignupScreen(),
      //     '/home': (context) => HomeScreen(),
      //   },
      // )
  // );
}

// class TopicSlideApp extends StatelessWidget {
//   const TopicSlideApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'TopicSlide',
//       theme: AppTheme.lightTheme,
//       debugShowCheckedModeBanner: false,
//       initialRoute: '/splash',
//       routes: {
//         '/splash': (context) =>  SplashScreen(),
//         '/login': (context) =>  LoginScreen(),
//         '/signup': (context) =>  SignupScreen(),
//       },
//     );
//   }
// }
