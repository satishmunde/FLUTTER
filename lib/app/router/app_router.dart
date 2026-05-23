import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:template/features/auth/presentation/controllers/auth_controller.dart';
import 'package:template/features/auth/presentation/pages/login_page.dart';
import 'package:template/features/auth/presentation/pages/login_otp_page.dart';
import 'package:template/features/welcome/presentation/pages/welcome_page.dart';
import 'package:template/features/splash/presentation/pages/splash_page.dart';
import 'package:template/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:template/features/settings/presentation/pages/settings_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  // Listen to the authControllerState changes to dynamically re-evaluate redirects!
  final authState = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: '/login-password',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/login-otp',
        builder: (context, state) => const LoginOtpPage(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
    redirect: (context, state) {
      final matched = state.matchedLocation;
      final loggingIn = matched == '/login-password' || matched == '/login-otp';
      final isSplashOrWelcome = matched == '/' || matched == '/welcome';

      // If we are checking the session locally, don't execute any redirects yet.
      if (authState is AuthInitial || authState is AuthLoading) {
        return null;
      }

      final loggedIn = authState is AuthAuthenticated;

      if (!loggedIn) {
        // If not logged in, only allow accessing login options, welcome, or splash page
        if (!loggingIn && !isSplashOrWelcome) {
          return '/welcome';
        }
        return null;
      }

      if (loggingIn || isSplashOrWelcome) {
        // If logged in and attempting to access splash, welcome or login, redirect to dashboard
        return '/dashboard';
      }

      // Allow access to other pages
      return null;
    },
  );
});
