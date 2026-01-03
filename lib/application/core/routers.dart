import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/application/core/go_router_observer.dart';
import 'package:todo_app/application/pages/home/home_page.dart';

final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

final GlobalKey<NavigatorState> _shellNavigationKey = GlobalKey<NavigatorState>(
  debugLabel: 'shell',
);

final routes = GoRouter(
  initialLocation: '/home',
  navigatorKey: _navigatorKey,
  observers: [GoRouterObserver()],
  routes: <RouteBase>[
    GoRoute(
      path: '/home',
      builder: (context, state) {
        return HomePage();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'settings',
          builder: (context, state) {
            return Container(
              color: Colors.blueGrey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => context.push('/home/start'),
                    child: Text('Go to Start'),
                  ),
                  TextButton(
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.push('/home/start');
                      }
                    },
                    child: Text('go back'),
                  ),
                ],
              ),
            );
          },
        ),
        GoRoute(
          path: 'start',
          builder: (context, state) {
            return Container(
              color: Colors.blueGrey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => context.push('/home/settings'),
                    child: Text('Go to settings'),
                  ),
                  TextButton(
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.push('/home/settings');
                      }
                    },
                    child: Text('go back'),
                  ),
                ],
              ),
            );
          },
        ),
        // ShellRoute(
        //   navigatorKey: _shellNavigationKey,
        //   builder: (context, state, child) => child,
        //   routes: GoRoute(
        //     path: '/home',
        //     builder: (context, state) => HomePage(key: state.pageKey),
        //   ),
        // ),
      ],
    ),
  ],
);
