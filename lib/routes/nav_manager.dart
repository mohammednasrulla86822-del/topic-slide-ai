import 'package:flutter/material.dart';
import '../global/global.dart';

class NavManager {
  static Future<dynamic> push(
      {required String routeName, Map<String, dynamic>? arguments}) {
    final context = Global.navigatorKey.currentContext;
    if (context == null) {
      debugPrint(
          'NavManager Error: navigatorKey.currentContext is null in push');
      return Future.value(null);
    }
    return Navigator.pushNamed(context, routeName, arguments: arguments);
  }

  static Future<dynamic> pushAndReplace(
      {required String routeName, Map<String, dynamic>? arguments}) {
    final context = Global.navigatorKey.currentContext;
    if (context == null) {
      debugPrint(
          'NavManager Error: navigatorKey.currentContext is null in pushAndReplace');
      return Future.value(null);
    }
    return Navigator.pushReplacementNamed(
        context, routeName, arguments: arguments);
  }

  static Future<dynamic> pushAndRemoveUntil(
      {required String routeName, Map<String, dynamic>? arguments}) {
    final context = Global.navigatorKey.currentContext;
    if (context == null) {
      debugPrint(
          'NavManager Error: navigatorKey.currentContext is null in pushAndRemoveUntil');
      return Future.value(null);
    }
    return Navigator.pushNamedAndRemoveUntil(
        context, routeName, (route) => false, arguments: arguments);
  }

  static void pop({Map<String, dynamic>? arguments}) {
    final context = Global.navigatorKey.currentContext;
    if (context == null) {
      debugPrint(
          'NavManager Error: navigatorKey.currentContext is null in pop');
      return;
    }
    Navigator.pop(context, arguments);
  }
}
