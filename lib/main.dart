import 'package:assignment/screena.dart';
import 'package:assignment/screenb.dart';
import 'package:assignment/screenc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() => runApp(const MyApp());

final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const ScreenA();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'screenb',
          builder: (BuildContext context, GoRouterState state) {
            return const ScreenB();
          },
          routes: <RouteBase>[
            GoRoute(
              path: 'screenc',
              builder: (BuildContext context, GoRouterState state) {
                return const ScreenC();
              },
            ),
          ],
        ),
      ],
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _router);
  }
}
