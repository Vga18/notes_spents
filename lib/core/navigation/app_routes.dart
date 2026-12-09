import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_spents/core/navigation/routes.dart';

import '../../view/auth/forgot_password_view.dart';
import '../../view/auth/login_view.dart';
import '../../view/auth/register_view.dart';
import '../../view/auth/splash_view.dart';
import '../../view/notes/balance_view.dart';
import '../../view/notes/notes_view.dart';
import '../../view/notes/spents_view.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: splashView,
    errorBuilder: (context, state) => _errorRoute(),
    routes: [
      GoRoute(
        path: splashView,
        name: 'splash',
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: loginView,
        name: 'login',
        builder: (context, state) => const LoginView(),
        routes: [
          GoRoute(
            path: registerView,
            name: 'register',
            builder: (context, state) => const RegisterView(),
          ),
          GoRoute(
            path: forgotPasswordView,
            name: 'forgotPassword',
            builder: (context, state) => const ForgotPasswordView(),
          ),
        ],
      ),
      GoRoute(
        path: balanceView,
        name: 'balance',
        builder: (context, state) {
          final userId = state.extra is String ? state.extra as String : '';
          return BalanceView(userId: userId);
        },
        routes: [
          GoRoute(
            path: activesView,
            name: 'actives',
            builder: (context, state) {
              final userId = state.extra is String ? state.extra as String : '';
              return NotesView(userId: userId);
            },
          ),
          GoRoute(
            path: spentsView,
            name: 'spents',
            builder: (context, state) {
              final userId = state.extra is String ? state.extra as String : '';
              return SpentsView(userId: userId);
            },
          ),
        ],
      ),
    ],
  );

  static Widget _errorRoute() {
    return const Scaffold(body: Center(child: Text("Error: View not found 58")));
  }
}
