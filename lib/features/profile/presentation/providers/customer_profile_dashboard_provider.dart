import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';

part 'customer_profile_dashboard_provider.g.dart';

class CustomerProfileDashboardData {
  final String id;
  final String fullName;
  final String phone;
  final String? whatsapp;
  final String? city;
  final String? avatarUrl;
  final bool isActive;
  final DateTime createdAt;
  final int totalOrders;
  final int completedOrders;
  final int reviewsCount;
  final int unreadNotificationsCount;

  const CustomerProfileDashboardData({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.whatsapp,
    required this.city,
    required this.avatarUrl,
    required this.isActive,
    required this.createdAt,
    required this.totalOrders,
    required this.completedOrders,
    required this.reviewsCount,
    required this.unreadNotificationsCount,
  });
}

@riverpod
class CustomerProfileDashboard extends _$CustomerProfileDashboard {
  @override
  FutureOr<CustomerProfileDashboardData> build() async {
    return _fetchDashboard();
  }

  Future<void> refreshDashboard() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchDashboard);
  }

  Future<CustomerProfileDashboardData> _fetchDashboard() async {
    final authState = ref.watch(authProvider);
    final user = authState.maybeWhen(
      authenticated: (u, _) => u,
      orElse: () => null,
    );

    if (user == null) {
      throw Exception('unauthenticated');
    }

    final supabase = ref.watch(supabaseClientProvider);

    final profileResponse = await supabase
        .from('profiles')
        .select('''
          id, full_name, phone, whatsapp,
          city, avatar_url, is_active,
          created_at, role
        ''')
        .eq('id', user.id)
        .single();

    final ordersResponse = await supabase
        .from('orders')
        .select('id, status, final_price, created_at')
        .eq('customer_id', user.id);

    final reviewsResponse = await supabase
        .from('reviews')
        .select('id')
        .eq('customer_id', user.id);

    final unreadNotificationsResponse = await supabase
        .from('notifications')
        .select('id')
        .eq('user_id', user.id)
        .eq('is_read', false);

    final orders = _castListMap(ordersResponse);
    final completedOrders = orders
        .where((item) => (item['status']?.toString() ?? '') == 'completed')
        .length;

    return CustomerProfileDashboardData(
      id: profileResponse['id']?.toString() ?? user.id,
      fullName: profileResponse['full_name']?.toString() ?? user.fullName ?? '',
      phone: profileResponse['phone']?.toString() ?? user.phone,
      whatsapp: profileResponse['whatsapp']?.toString(),
      city: profileResponse['city']?.toString(),
      avatarUrl: profileResponse['avatar_url']?.toString(),
      isActive: _toBool(profileResponse['is_active']),
      createdAt: _toDate(profileResponse['created_at']),
      totalOrders: orders.length,
      completedOrders: completedOrders,
      reviewsCount: _castListMap(reviewsResponse).length,
      unreadNotificationsCount: _castListMap(
        unreadNotificationsResponse,
      ).length,
    );
  }

  List<Map<String, dynamic>> _castListMap(dynamic raw) {
    if (raw is! List) return const <Map<String, dynamic>>[];
    return raw
        .whereType<Map>()
        .map((item) => item.map((key, value) => MapEntry('$key', value)))
        .toList();
  }

  DateTime _toDate(dynamic raw) {
    if (raw is DateTime) return raw;
    if (raw is String) {
      return DateTime.tryParse(raw) ?? DateTime.now();
    }
    return DateTime.now();
  }

  bool _toBool(dynamic raw) {
    if (raw is bool) return raw;
    if (raw is num) return raw != 0;
    if (raw is String) {
      final value = raw.toLowerCase().trim();
      return value == 'true' || value == '1';
    }
    return true;
  }
}

@Riverpod(keepAlive: true)
Future<String> appVersion(Ref ref) async {
  final packageInfo = await PackageInfo.fromPlatform();
  return packageInfo.version;
}
