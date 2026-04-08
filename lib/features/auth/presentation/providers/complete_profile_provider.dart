import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'complete_profile_provider.g.dart';

@riverpod
class CompleteProfileNotifier extends _$CompleteProfileNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> submitProfile(UserRole role, String phone) async {
    state = const AsyncLoading();
    
    try {
      final supabase = ref.read(supabaseClientProvider);
      final session = supabase.auth.currentSession;
      
      if (session != null && session.user.id.isNotEmpty) {
        await supabase.auth.updateUser(
          UserAttributes(
            data: {
              'phone': phone,
              'role': role.name,
            },
          ),
        );

        await supabase.from('profiles').update({
          'phone': phone,
          'role': role.name,
        }).eq('id', session.user.id);
      }
      
      await ref.read(authProvider.notifier).checkAuthStatus();
      
      state = const AsyncData(null);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}
