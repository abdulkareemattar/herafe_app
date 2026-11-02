import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../craftsmen/domain/entities/craftsman_profile_entity.dart';
import '../../../../core/di/profile_dependency_providers.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/presentation/providers/auth_state.dart';

part 'craftsman_profile_provider.g.dart';

@riverpod
class CraftsmanProfile extends _$CraftsmanProfile {
  @override
  FutureOr<CraftsmanProfileEntity?> build() async {
    final authState = ref.watch(authProvider);
    final user = authState.maybeWhen(
      authenticated: (u, _) => u,
      orElse: () => null,
    );

    if (user == null) return null;

    final repository = ref.watch(profileRepositoryProvider);
    final result = await repository.getCraftsmanProfile(user.id);

    return result.fold(
      (failure) => throw Exception(failure.message),
      (profile) => profile,
    );
  }

  Future<void> toggleAvailability(bool isAvailable) async {
    final currentProfile = state.value;
    if (currentProfile == null) return;

    final repository = ref.read(profileRepositoryProvider);

    // Create an updated profile entity
    final updatedProfile = currentProfile.copyWith(isAvailable: isAvailable);

    // Optimistic update
    state = AsyncValue.data(updatedProfile);

    final result = await repository.updateCraftsmanProfile(updatedProfile);

    result.fold(
      (failure) {
        // Revert on failure
        state = AsyncValue.data(currentProfile);
      },
      (success) {
        // Successfully updated
        state = AsyncValue.data(success);
      },
    );
  }
}
