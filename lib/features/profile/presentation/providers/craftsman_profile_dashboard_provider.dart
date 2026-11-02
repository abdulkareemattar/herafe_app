import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/craftsmen/domain/entities/portfolio_item_entity.dart';
import 'package:harafi/features/profile/data/models/craftsman_analytics_model.dart';
import 'package:harafi/features/profile/domain/entities/craftsman_analytics_entity.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_profile_provider.dart';

part 'craftsman_profile_dashboard_provider.g.dart';

enum CraftsmanProfileDashboardMessage {
  none,
  availabilityUpdated,
  unknownError,
}

class CraftsmanProfileDashboardData {
  final String craftsmanProfileId;
  final String userId;
  final String fullName;
  final String phone;
  final String? whatsapp;
  final String? city;
  final String? avatarUrl;
  final String? bio;
  final int? craftId;
  final String craftName;
  final double priceStarts;
  final int yearsExp;
  final bool isAvailable;
  final bool isUpdatingAvailability;
  final double avgRating;
  final int totalReviews;
  final VerificationStatus verificationStatus;
  final DateTime createdAt;
  final CraftsmanAnalyticsEntity analytics;
  final int totalOrders;
  final int activeOrders;
  final int unreadNotificationsCount;
  final List<PortfolioItemEntity> portfolioItems;
  final CraftsmanProfileDashboardMessage message;

  const CraftsmanProfileDashboardData({
    required this.craftsmanProfileId,
    required this.userId,
    required this.fullName,
    required this.phone,
    required this.whatsapp,
    required this.city,
    required this.avatarUrl,
    required this.bio,
    required this.craftId,
    required this.craftName,
    required this.priceStarts,
    required this.yearsExp,
    required this.isAvailable,
    required this.isUpdatingAvailability,
    required this.avgRating,
    required this.totalReviews,
    required this.verificationStatus,
    required this.createdAt,
    required this.analytics,
    required this.totalOrders,
    required this.activeOrders,
    required this.unreadNotificationsCount,
    required this.portfolioItems,
    required this.message,
  });

  CraftsmanProfileDashboardData copyWith({
    String? craftsmanProfileId,
    String? userId,
    String? fullName,
    String? phone,
    String? whatsapp,
    String? city,
    String? avatarUrl,
    String? bio,
    int? craftId,
    String? craftName,
    double? priceStarts,
    int? yearsExp,
    bool? isAvailable,
    bool? isUpdatingAvailability,
    double? avgRating,
    int? totalReviews,
    VerificationStatus? verificationStatus,
    DateTime? createdAt,
    CraftsmanAnalyticsEntity? analytics,
    int? totalOrders,
    int? activeOrders,
    int? unreadNotificationsCount,
    List<PortfolioItemEntity>? portfolioItems,
    CraftsmanProfileDashboardMessage? message,
  }) {
    return CraftsmanProfileDashboardData(
      craftsmanProfileId: craftsmanProfileId ?? this.craftsmanProfileId,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      city: city ?? this.city,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      craftId: craftId ?? this.craftId,
      craftName: craftName ?? this.craftName,
      priceStarts: priceStarts ?? this.priceStarts,
      yearsExp: yearsExp ?? this.yearsExp,
      isAvailable: isAvailable ?? this.isAvailable,
      isUpdatingAvailability:
          isUpdatingAvailability ?? this.isUpdatingAvailability,
      avgRating: avgRating ?? this.avgRating,
      totalReviews: totalReviews ?? this.totalReviews,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      createdAt: createdAt ?? this.createdAt,
      analytics: analytics ?? this.analytics,
      totalOrders: totalOrders ?? this.totalOrders,
      activeOrders: activeOrders ?? this.activeOrders,
      unreadNotificationsCount:
          unreadNotificationsCount ?? this.unreadNotificationsCount,
      portfolioItems: portfolioItems ?? this.portfolioItems,
      message: message ?? this.message,
    );
  }
}

@riverpod
class CraftsmanProfileDashboard extends _$CraftsmanProfileDashboard {
  @override
  FutureOr<CraftsmanProfileDashboardData> build() async {
    return _fetchDashboard();
  }

  Future<void> refreshDashboard() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchDashboard);
  }

  Future<void> toggleAvailability(bool isAvailable) async {
    final current = state.asData?.value;
    if (current == null || current.isUpdatingAvailability) return;

    state = AsyncData(
      current.copyWith(
        isAvailable: isAvailable,
        isUpdatingAvailability: true,
        message: CraftsmanProfileDashboardMessage.none,
      ),
    );

    try {
      final supabase = ref.read(supabaseClientProvider);
      await supabase
          .from('craftsman_profiles')
          .update({'is_available': isAvailable})
          .eq('id', current.craftsmanProfileId);

      // Keep home and profile availability state in sync across tabs.
      ref.invalidate(craftsmanProfileProvider);

      state = AsyncData(
        current.copyWith(
          isAvailable: isAvailable,
          isUpdatingAvailability: false,
          message: CraftsmanProfileDashboardMessage.availabilityUpdated,
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(
          isUpdatingAvailability: false,
          message: CraftsmanProfileDashboardMessage.unknownError,
        ),
      );
    }
  }

  void clearMessage() {
    final current = state.asData?.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(message: CraftsmanProfileDashboardMessage.none),
    );
  }

  Future<CraftsmanProfileDashboardData> _fetchDashboard() async {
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
        .from('craftsman_profiles')
        .select('''
          id, user_id, craft_id, bio, price_starts, years_exp,
          is_available, avg_rating, total_reviews,
          verification_status, created_at,
          profiles(
            id, full_name, phone, whatsapp,
            city, avatar_url, created_at
          ),
          crafts(id, name)
        ''')
        .eq('user_id', user.id)
        .single();

    final craftsmanId = profileResponse['id']?.toString() ?? '';

    final analyticsRaw = await supabase.rpc(
      'get_craftsman_analytics',
      params: {'p_craftsman_id': craftsmanId},
    );

    final analytics = CraftsmanAnalyticsModel.fromRpc(analyticsRaw).toEntity();

    final ordersResponse = await supabase
        .from('orders')
        .select('id, status')
        .eq('craftsman_id', craftsmanId);

    final orders = _castListMap(ordersResponse);

    final activeOrders = orders
        .where(
          (item) => const {
            'accepted',
            'in_progress',
          }.contains(item['status']?.toString()),
        )
        .length;

    final unreadNotificationsResponse = await supabase
        .from('notifications')
        .select('id')
        .eq('user_id', user.id)
        .eq('is_read', false);

    final portfolioResponse = await supabase
        .from('portfolio_items')
        .select('id, craftsman_id, image_url, description, created_at')
        .eq('craftsman_id', craftsmanId)
        .order('created_at', ascending: false);

    final profileData = _castMap(profileResponse['profiles']);
    final craftData = _castMap(profileResponse['crafts']);

    final portfolioItems = _castListMap(portfolioResponse)
        .map(
          (item) => PortfolioItemEntity(
            id: item['id']?.toString() ?? '',
            craftsmanId: item['craftsman_id']?.toString() ?? craftsmanId,
            imageUrl: item['image_url']?.toString() ?? '',
            description: item['description']?.toString(),
            createdAt: _toDateOrNull(item['created_at']),
          ),
        )
        .toList();

    return CraftsmanProfileDashboardData(
      craftsmanProfileId: craftsmanId,
      userId: profileResponse['user_id']?.toString() ?? user.id,
      fullName: profileData['full_name']?.toString() ?? user.fullName ?? '',
      phone: profileData['phone']?.toString() ?? user.phone,
      whatsapp: profileData['whatsapp']?.toString(),
      city: profileData['city']?.toString(),
      avatarUrl: profileData['avatar_url']?.toString(),
      bio: profileResponse['bio']?.toString(),
      craftId: _toIntOrNull(profileResponse['craft_id']),
      craftName: craftData['name']?.toString() ?? '',
      priceStarts: _toDouble(profileResponse['price_starts']),
      yearsExp: _toInt(profileResponse['years_exp']),
      isAvailable: _toBool(profileResponse['is_available']),
      isUpdatingAvailability: false,
      avgRating: _toDouble(profileResponse['avg_rating']),
      totalReviews: _toInt(profileResponse['total_reviews']),
      verificationStatus: _toVerificationStatus(
        profileResponse['verification_status'],
      ),
      createdAt:
          _toDateOrNull(profileData['created_at']) ??
          _toDate(profileResponse['created_at']),
      analytics: analytics,
      totalOrders: orders.length,
      activeOrders: activeOrders,
      unreadNotificationsCount: _castListMap(
        unreadNotificationsResponse,
      ).length,
      portfolioItems: portfolioItems,
      message: CraftsmanProfileDashboardMessage.none,
    );
  }

  List<Map<String, dynamic>> _castListMap(dynamic raw) {
    if (raw is! List) return const <Map<String, dynamic>>[];
    return raw
        .whereType<Map>()
        .map((item) => item.map((key, value) => MapEntry('$key', value)))
        .toList();
  }

  Map<String, dynamic> _castMap(dynamic raw) {
    if (raw is! Map) return const <String, dynamic>{};
    return raw.map((key, value) => MapEntry('$key', value));
  }

  bool _toBool(dynamic raw) {
    if (raw is bool) return raw;
    if (raw is num) return raw != 0;
    if (raw is String) {
      final value = raw.toLowerCase().trim();
      return value == 'true' || value == '1';
    }
    return false;
  }

  double _toDouble(dynamic raw) {
    if (raw is num) return raw.toDouble();
    if (raw is String) return double.tryParse(raw) ?? 0;
    return 0;
  }

  int _toInt(dynamic raw) {
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    if (raw is String) return int.tryParse(raw) ?? 0;
    return 0;
  }

  int? _toIntOrNull(dynamic raw) {
    if (raw == null) return null;
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    if (raw is String) return int.tryParse(raw);
    return null;
  }

  DateTime _toDate(dynamic raw) {
    if (raw is DateTime) return raw;
    if (raw is String) {
      return DateTime.tryParse(raw) ?? DateTime.now();
    }
    return DateTime.now();
  }

  DateTime? _toDateOrNull(dynamic raw) {
    if (raw == null) return null;
    if (raw is DateTime) return raw;
    if (raw is String) return DateTime.tryParse(raw);
    return null;
  }

  VerificationStatus _toVerificationStatus(dynamic raw) {
    final value = raw?.toString().trim().toLowerCase();
    switch (value) {
      case 'verified':
        return VerificationStatus.verified;
      case 'pending':
        return VerificationStatus.pending;
      case 'rejected':
        return VerificationStatus.rejected;
      case 'unverified':
      default:
        return VerificationStatus.unverified;
    }
  }
}
