import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/providers/auth_state.dart';
// Role is imported via app_routes.dart now or we could still import user_entity.
// but it is not directly needed here except for when AppRoute handles it.
import '../enums/app_routes_enums.dart';

part 'app_router.g.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
GoRouter goRouter(Ref ref) {
  final authNotifier = ref.watch(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.onboarding.path,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isAuth = authNotifier.maybeMap(
        authenticated: (_) => true,
        orElse: () => false,
      );
      final isLoggingIn =
          state.matchedLocation == AppRoutes.login.path ||
          state.matchedLocation == AppRoutes.register.path ||
          state.matchedLocation == AppRoutes.otp.path ||
          state.matchedLocation == AppRoutes.onboarding.path;

      if (!isAuth) {
        return isLoggingIn ? null : AppRoutes.onboarding.path;
      }

      if (isLoggingIn) {
        return AppRoutes.home.path;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding.path,
        name: AppRoutes.onboarding.name,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login.path,
        name: AppRoutes.login.name,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register.path,
        name: AppRoutes.register.name,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp.path,
        name: AppRoutes.otp.name,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'OTP Verification'),
      ),
      GoRoute(
        path: AppRoutes.home.path,
        name: AppRoutes.home.name,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Customer Home'),
      ),
      GoRoute(
        path: AppRoutes.search.path,
        name: AppRoutes.search.name,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Search Craftsmen'),
      ),
      GoRoute(
        path: AppRoutes.craftsmanDetails.path,
        name: AppRoutes.craftsmanDetails.name,
        builder: (context, state) =>
            PlaceholderScreen(title: 'Craftsman ${state.pathParameters['id']}'),
      ),
      GoRoute(
        path: AppRoutes.orders.path,
        name: AppRoutes.orders.name,
        builder: (context, state) => const PlaceholderScreen(title: 'Orders'),
      ),
      GoRoute(
        path: AppRoutes.craftsmanHome.path,
        name: AppRoutes.craftsmanHome.name,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Craftsman Dashboard'),
      ),
      GoRoute(
        path: AppRoutes.craftsmanOnboarding.path,
        name: AppRoutes.craftsmanOnboarding.name,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Complete Craftsman Profile'),
      ),
    ],
  );
}

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          '$title Screen',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
