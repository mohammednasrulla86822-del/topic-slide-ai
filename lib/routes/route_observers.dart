import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class RouteObservers<R extends Route<dynamic>> extends RouteObserver<R> {
  final List<String> history = [];

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    var name = route.settings.name ?? '';
    if (name.isNotEmpty) history.add(name);
    if (kDebugMode) {
      debugPrint('didPush \\${history}');
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    history.remove(route.settings.name);
    if (kDebugMode) {
      debugPrint('didPop \\${history}');
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute != null) {
      var index = history.indexWhere((element) =>
      element == oldRoute?.settings.name);
      var name = newRoute.settings.name ?? '';
      if (name.isNotEmpty) {
        if (index > 0) {
          history[index] = name;
        } else {
          history.add(name);
        }
      }
    }
    if (kDebugMode) {
      debugPrint('didReplace \\${history}');
    }
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    history.remove(route.settings.name);
    if (kDebugMode) {
      debugPrint('didRemove \\${history}');
    }
  }
}
