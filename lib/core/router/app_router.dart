import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/features/auth/presentation/screens/complete_craftsman_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/reviews/presentation/screens/add_review_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/email_confirmation_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/complete_profile_screen.dart';
import '../../features/craftsmen/presentation/screens/search_screen.dart';
import '../../features/orders/presentation/screens/customer_orders_screen.dart';
import '../../features/orders/presentation/screens/customer/new_order_screen.dart';
import '../../features/craftsmen/presentation/screens/craftsman_details_screen.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/craftsman_home_screen.dart';
import '../../features/main/presentation/screens/main_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/main/presentation/screens/main_craftsman_screen.dart';
import '../../features/orders/presentation/screens/craftsman_orders_screen.dart';
import '../../features/profile/presentation/screens/craftsman_stats_screen.dart';
import '../../features/profile/presentation/screens/craftsman_profile_screen.dart';
import '../../features/auth/presentation/providers/auth_state.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../core/enums/user_role_enums.dart';
import '../../core/services/shared_prefs_service.dart';
import '../enums/app_routes_enums.dart';
import '../../features/orders/domain/entities/order_entity.dart';
import '../../features/orders/presentation/screens/shared/order_detail_screen.dart';
import '../../shared/widgets/shared_app_bar.dart';

part 'app_router.g.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
GoRouter goRouter(Ref ref) {
  final routerListenable = ValueNotifier<bool>(true);
  ref.onDispose(routerListenable.dispose);

  ref.listen(
    authProvider,
    (previous, next) => routerListenable.value = !routerListenable.value,
  );
  ref.listen(
    onboardingStatusProvider,
    (previous, next) => routerListenable.value = !routerListenable.value,
  );

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.splash.path,
    refreshListenable: routerListenable,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final authState = ref.read(authProvider);
      final hasSeenOnboarding = ref.read(onboardingStatusProvider);
      final location = state.matchedLocation;

      final isSplashRoute =
          location == AppRoutes.splash.path ||
          location == AppRoutes.loginCallback.path;
      final isOnboardingRoute = location == AppRoutes.onboarding.path;
      final isGuestRoute = {
        AppRoutes.login.path,
        AppRoutes.register.path,
        AppRoutes.forgotPassword.path,
        AppRoutes.onboarding.path,
      }.contains(location);

      return authState.maybeMap(
        initial: (_) => isSplashRoute ? null : AppRoutes.splash.path,
        loading: (_) {
          if (isGuestRoute) return null; // Don't redirect if filling a form
          return isSplashRoute ? null : AppRoutes.splash.path;
        },
        authenticated: (auth) {
          if (!auth.user.isActive) {
            return location == AppRoutes.emailConfirmation.path
                ? null
                : AppRoutes.emailConfirmation.path;
          }
          if (auth.user.phone.isEmpty) {
            return location == AppRoutes.completeProfile.path
                ? null
                : AppRoutes.completeProfile.path;
          }

          final isCraftsman = auth.user.role == UserRole.craftsman;
          if (isCraftsman && !auth.user.hasCraftsmanProfile) {
            return location == AppRoutes.completeCraftsmanProfile.path
                ? null
                : AppRoutes.completeCraftsmanProfile.path;
          }

          final targetHome = isCraftsman
              ? AppRoutes.craftsmanHome.path
              : AppRoutes.home.path;

          final isInvalidRoute =
              isSplashRoute ||
              isGuestRoute ||
              location == AppRoutes.completeProfile.path ||
              location == AppRoutes.completeCraftsmanProfile.path ||
              location == AppRoutes.emailConfirmation.path;
          final isWrongHome =
              (isCraftsman && location == AppRoutes.home.path) ||
              (!isCraftsman && location == AppRoutes.craftsmanHome.path);

          if (isInvalidRoute || isWrongHome) return targetHome;
          return null;
        },
        orElse: () {
          if (!hasSeenOnboarding) {
            return isOnboardingRoute ? null : AppRoutes.onboarding.path;
          }
          if (isOnboardingRoute || (!isGuestRoute)) {
            return AppRoutes.login.path;
          }
          return null;
        },
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash.path,
        name: AppRoutes.splash.name,
        builder: (context, state) => const SplashScreen(),
      ),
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
        builder: (context, state) => const Scaffold(
          appBar: SharedAppBar(title: 'OTP Verification', showBackButton: true),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home.path,
                name: AppRoutes.home.name,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.search.path,
                name: AppRoutes.search.name,
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.orders.path,
                name: AppRoutes.orders.name,
                builder: (context, state) => const CustomerOrdersScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile.path,
                name: AppRoutes.profile.name,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.newOrder.path,
        name: AppRoutes.newOrder.name,
        builder: (context, state) {
          final craftsmanId = state.extra as String? ?? '';
          return NewOrderScreen(craftsmanId: craftsmanId);
        },
      ),
      GoRoute(
        path: AppRoutes.orderDetails.path,
        name: AppRoutes.orderDetails.name,
        builder: (context, state) {
          final order = state.extra as OrderEntity;
          return OrderDetailScreen(order: order);
        },
      ),
      GoRoute(
        path: AppRoutes.addReview.path,
        name: AppRoutes.addReview.name,
        builder: (context, state) {
          final pathCraftsmanId = state.pathParameters['id'] ?? '';
          final extras = state.extra is Map<String, dynamic>
              ? state.extra as Map<String, dynamic>
              : <String, dynamic>{};

          final extrasCraftsmanId = extras['craftsmanId'] as String?;

          return AddReviewScreen(
            craftsmanId: (extrasCraftsmanId != null && extrasCraftsmanId.isNotEmpty)
                ? extrasCraftsmanId
                : pathCraftsmanId,
            craftsmanName: extras['craftsmanName'] as String? ?? 'حرفي',
            craftName: extras['craftName'] as String? ?? 'طلب خدمة',
            avatarUrl: extras['avatarUrl'] as String?,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.craftsmanOrderDetails.path,
        name: AppRoutes.craftsmanOrderDetails.name,
        builder: (context, state) {
          final order = state.extra as OrderEntity;
          return OrderDetailScreen(order: order);
        },
      ),
      GoRoute(
        path: AppRoutes.craftsmanDetails.path,
        name: AppRoutes.craftsmanDetails.name,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          final craftsmanData = state.extra; // Could be CraftsmanSummaryEntity
          return CraftsmanDetailsScreen(id: id, craftsmanData: craftsmanData);
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainCraftsmanScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.craftsmanHome.path,
                name: AppRoutes.craftsmanHome.name,
                builder: (context, state) => const CraftsmanHomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.craftsmanOrders.path,
                name: AppRoutes.craftsmanOrders.name,
                builder: (context, state) => const CraftsmanOrdersScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.craftsmanStats.path,
                name: AppRoutes.craftsmanStats.name,
                builder: (context, state) => const CraftsmanStatsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.craftsmanProfile.path,
                name: AppRoutes.craftsmanProfile.name,
                builder: (context, state) => const CraftsmanProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.completeCraftsmanProfile.path,
        name: AppRoutes.completeCraftsmanProfile.name,
        builder: (context, state) => const CompleteCraftsmanProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifications.path,
        name: AppRoutes.notifications.name,
        builder: (context, state) => const NotificationsScreen(),
      ),
    ],
  );
}
