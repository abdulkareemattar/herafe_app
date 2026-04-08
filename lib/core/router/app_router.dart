import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/email_confirmation_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/complete_profile_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/orders/presentation/screens/orders_screen.dart';
import '../../features/craftsman_details/presentation/screens/craftsman_details_screen.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/craftsman_home_screen.dart';
import '../../features/auth/presentation/providers/auth_state.dart';
import '../../core/enums/user_role_enums.dart';

import '../../core/services/shared_prefs_service.dart';
import '../enums/app_routes_enums.dart';

part 'app_router.g.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
GoRouter goRouter(Ref ref) {
  final routerListenable = ValueNotifier<bool>(true);
  ref.onDispose(routerListenable.dispose);

  // Make GoRouter react to auth state and onboarding state changes
  ref.listen(authProvider, (_, __) => routerListenable.value = !routerListenable.value);
  ref.listen(onboardingStatusProvider, (_, __) => routerListenable.value = !routerListenable.value);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.onboarding.path,
    refreshListenable: routerListenable,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final authState = ref.read(authProvider);
      final hasSeenOnboarding = ref.read(onboardingStatusProvider);
      final location = state.matchedLocation;

      // 1. Define distinct route groups to simplify conditions
      final isSplashRoute = location == AppRoutes.splash.path || location == AppRoutes.loginCallback.path;
      final isOnboardingRoute = location == AppRoutes.onboarding.path;
      final isGuestRoute = {
        AppRoutes.login.path,
        AppRoutes.register.path,
        AppRoutes.forgotPassword.path,
        AppRoutes.onboarding.path,
      }.contains(location);

      return authState.maybeMap(
        // While initializing or loading, hold on the Splash screen
        initial: (_) => isSplashRoute ? null : AppRoutes.splash.path,
        loading: (_) => isSplashRoute ? null : AppRoutes.splash.path,

        // If authenticated, process the user requirements
        authenticated: (state) {
          // A: Missing Email Confirmation
          if (!state.user.isActive) {
            return location == AppRoutes.emailConfirmation.path ? null : AppRoutes.emailConfirmation.path;
          }
          
          // B: Missing Profile Data (Social Logins)
          if (state.user.phone.isEmpty) {
            return location == AppRoutes.completeProfile.path ? null : AppRoutes.completeProfile.path;
          }

          // C: User is fully ready. Determine their assigned home page
          final isCraftsman = state.user.role == UserRole.craftsman;
          final targetHome = isCraftsman ? AppRoutes.craftsmanHome.path : AppRoutes.home.path;

          // Prevent access to Guest, Auth screens, or the wrong Role-Home screen
          final isTryingToAccessGuestOrProfileSetup = isSplashRoute || isGuestRoute || 
                location == AppRoutes.completeProfile.path || 
                location == AppRoutes.emailConfirmation.path;
          final isTryingToAccessWrongHome = (isCraftsman && location == AppRoutes.home.path) || 
                                            (!isCraftsman && location == AppRoutes.craftsmanHome.path);

          if (isTryingToAccessGuestOrProfileSetup || isTryingToAccessWrongHome) {
            return targetHome;
          }

          return null; // Proceed.
        },

        // Unauthenticated or Error: Must be on a guest-allowed route. 
        orElse: () {
          // Check onboarding first before anything else
          if (!hasSeenOnboarding) {
            return isOnboardingRoute ? null : AppRoutes.onboarding.path;
          }
          
          // If they saw onboarding, redirect them to login if they try to view onboarding again or navigate somewhere invalid
          if (isOnboardingRoute || (!isGuestRoute && !isSplashRoute)) {
            return AppRoutes.login.path;
          }

          return null; // Allowed guest route
        },
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash.path,
        name: AppRoutes.splash.name,
        builder: (context, state) => const SplashScreen(),
      ),
      // Dummy route specifically to accept the auth callback deep link
      // Since supabase processes the URI internally, we just show a splash screen here
      GoRoute(
        path: AppRoutes.loginCallback.path,
        name: AppRoutes.loginCallback.name,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.completeProfile.path,
        name: AppRoutes.completeProfile.name,
        builder: (context, state) => const CompleteProfileScreen(),
      ),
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
        path: AppRoutes.emailConfirmation.path,
        name: AppRoutes.emailConfirmation.name,
        builder: (context, state) {
          final email = state.extra as String? ?? '';
          return EmailConfirmationScreen(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.forgotPassword.path,
        name: AppRoutes.forgotPassword.name,
        builder: (context, state) => const ForgotPasswordScreen(),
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
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.search.path,
        name: AppRoutes.search.name,
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: AppRoutes.craftsmanDetails.path,
        name: AppRoutes.craftsmanDetails.name,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return CraftsmanDetailsScreen(id: id);
        },
      ),
      GoRoute(
        path: AppRoutes.orders.path,
        name: AppRoutes.orders.name,
        builder: (context, state) => const OrdersScreen(),
      ),
      GoRoute(
        path: AppRoutes.craftsmanHome.path,
        name: AppRoutes.craftsmanHome.name,
        builder: (context, state) => const CraftsmanHomeScreen(),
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
