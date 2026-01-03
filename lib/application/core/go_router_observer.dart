import 'package:flutter/material.dart';

class GoRouterObserver extends NavigatorObserver {
  @override
  void didChangeTop(Route<dynamic> topRoute, Route<dynamic>? previousTopRoute) {
    debugPrint('did Change Top: ${topRoute.settings.name}');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    debugPrint(
      'did pop : ${route.settings.name} previous route:${previousRoute?.settings.name}',
    );
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    debugPrint(
      'did push : ${route.settings.name} previous route:${previousRoute?.settings.name}',
    );
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    debugPrint(
      'did remove : ${route.settings.name} previous route:${previousRoute?.settings.name}',
    );
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    debugPrint(
      'did replace : ${newRoute?.settings.name} old route:${oldRoute?.settings.name}',
    );
  }

  @override
  void didStartUserGesture(
    Route<dynamic> route,
    Route<dynamic>? previousRoute,
  ) {
    debugPrint('did start use gesture : ${route.settings.name}');
  }

  @override
  void didStopUserGesture() {
    debugPrint('did stop use gesture ');
  }
}
