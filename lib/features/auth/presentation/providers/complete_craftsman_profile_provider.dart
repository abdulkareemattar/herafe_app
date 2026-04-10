import 'dart:io';

import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/enums/status_enums.dart';
import 'package:harafi/core/di/profile_dependency_providers.dart';
import '../../../../features/craftsmen/domain/entities/craftsman_profile_entity.dart';
import '../../../../features/portfolio/presentation/providers/portfolio_provider.dart';
import '../../presentation/providers/auth_provider.dart';

part 'complete_craftsman_profile_provider.g.dart';

@riverpod
class CompleteCraftsmanProfile extends _$CompleteCraftsmanProfile {
  @override
  AsyncValue<void> build() {
    return const AsyncValue.data(null);
  }

  Future<void> submitCraftsmanProfile({
    required String city,
    required String bio,
    required int craftId,
    required int yearsExp,
    required double priceStarts,
    required List<File> portfolioImages,
  }) async {
    state = const AsyncValue.loading();

    // get user ID from auth state
    final authState = ref.read(authProvider);
    final user = authState.maybeMap(
      authenticated: (data) => data.user,
      orElse: () => null,
    );
    if (user == null) {
      state = AsyncValue.error('User not found', StackTrace.current);
      return;
    }

    final repository = ref.read(profileRepositoryProvider);
    final craftsmanProfile = CraftsmanProfileEntity(
      id: user.id, // Using user_id as the primary key id as well
      userId: user.id,
      craftId: craftId,
      city: city,
      bio: bio,
      yearsExp: yearsExp,
      priceStarts: priceStarts,
      isAvailable: true,
      avgRating: 0.0,
      totalReviews: 0,
      verificationStatus: VerificationStatus.pending,
      createdAt: DateTime.now(),
    );

    final result = await repository.createCraftsmanProfile(craftsmanProfile);

    result.fold(
      (failure) {
        state = AsyncValue.error(failure.message, StackTrace.current);
      },
      (success) async {
        // Upload portfolio images concurrently if there are any
        if (portfolioImages.isNotEmpty) {
          final portfolioRepo = ref.read(portfolioRepositoryProvider);

          await Future.wait(
            portfolioImages.map(
              (imageFile) => portfolioRepo.addPortfolioItem(
                craftsmanId: user.id,
                imageFile: imageFile,
              ),
            ),
          );
        }

        state = const AsyncValue.data(null);
        // Refresh Auth State so router detects hasCraftsmanProfile = true
        ref.read(authProvider.notifier).checkAuthStatus();
      },
    );
  }
}
