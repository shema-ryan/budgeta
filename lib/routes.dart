// Navigation controller
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

//local imports
import './screens/screen.dart';

final router = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: '/',
  errorPageBuilder: (context, state) =>
      MaterialPage(key: state.pageKey, child: ErrorScreen()),
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: 'homescreen',
      pageBuilder: (context, state) =>
          MaterialPage(child: HomeScreen(), key: state.pageKey),
    ),
     GoRoute(
      path: '/signUp',
      name: 'signUp',
      pageBuilder: (context, state) =>
          MaterialPage(child: SignUpScreen(), key: state.pageKey),
    ),
  ],
);
