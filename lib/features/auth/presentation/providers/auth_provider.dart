import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/user_entity.dart';
import 'auth_state.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    // Initial state: not authenticated
    // In a real app, this would check Supabase session
    return const AuthState.unauthenticated();
  }

  void checkAuthStatus() {
    // TODO: Check if user is logged in
  }

  void login(String phone) async {
    state = const AuthState.loading();
    await Future.delayed(const Duration(seconds: 1));
    state = AuthState.authenticated(
      user: UserEntity(
        id: '123',
        phone: phone,
        role: UserRole.customer,
      ),
      profileCompleted: true,
    );
  }

  void logout() {
    state = const AuthState.unauthenticated();
  }
}
