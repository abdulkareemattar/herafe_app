import 'package:harafi/core/enums/user_role_enums.dart';

enum AppRoutes {
  splash(path: '/splash', allowedRoles: []),
  loginCallback(path: '/login-callback', allowedRoles: []),
  completeProfile(path: '/complete-profile', allowedRoles: []),
  completeCraftsmanProfile(
    path: '/complete-craftsman-profile',
    allowedRoles: [],
  ),
  onboarding(path: '/onboarding', allowedRoles: []),
  login(path: '/login', allowedRoles: []),
  register(path: '/register', allowedRoles: []),
  emailConfirmation(path: '/email_confirmation', allowedRoles: []),
  forgotPassword(path: '/forgot_password', allowedRoles: []),
  otp(path: '/otp', allowedRoles: []),

  home(path: '/home', allowedRoles: [UserRole.customer, UserRole.admin]),
  search(path: '/search', allowedRoles: [UserRole.customer, UserRole.admin]),
  craftsmanDetails(
    path: '/craftsman/:id',
    allowedRoles: [UserRole.customer, UserRole.admin],
  ),
  newOrder(
    path: '/new-order',
    allowedRoles: [UserRole.customer, UserRole.admin],
  ),
  orders(path: '/orders', allowedRoles: [UserRole.customer, UserRole.admin]),
  orderDetails(
    path: '/order/:id',
    allowedRoles: [UserRole.customer, UserRole.admin],
  ),
  addReview(
    path: '/add-review/:id',
    allowedRoles: [UserRole.customer, UserRole.admin],
  ),
  notifications(
    path: '/notifications',
    allowedRoles: [UserRole.customer, UserRole.craftsman, UserRole.admin],
  ),
  profile(
    path: '/profile',
    allowedRoles: [UserRole.customer, UserRole.craftsman, UserRole.admin],
  ),

  craftsmanHome(
    path: '/craftsman-home',
    allowedRoles: [UserRole.craftsman, UserRole.admin],
  ),
  craftsmanOrders(
    path: '/craftsman-orders',
    allowedRoles: [UserRole.craftsman, UserRole.admin],
  ),
  craftsmanOrderDetails(
    path: '/craftsman-order/:id',
    allowedRoles: [UserRole.craftsman, UserRole.admin],
  ),
  craftsmanProfile(
    path: '/craftsman-profile',
    allowedRoles: [UserRole.craftsman, UserRole.admin],
  ),
  craftsmanStats(
    path: '/craftsman-stats',
    allowedRoles: [UserRole.craftsman, UserRole.admin],
  );

  const AppRoutes({
    required this.path,
    this.allowedRoles = const [
      UserRole.customer,
      UserRole.craftsman,
      UserRole.admin,
    ],
  });

  final String path;
  final List<UserRole> allowedRoles;
}
