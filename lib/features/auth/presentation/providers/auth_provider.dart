import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/features/auth/domain/entities/user_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/enums/user_role_enums.dart';

import 'package:harafi/features/auth/domain/usecases/login_usecase.dart';
import 'package:harafi/features/auth/domain/usecases/register_usecase.dart';
import 'package:harafi/core/di/auth_dependency_providers.dart';
import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/shared/utils/push_notification_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
import 'auth_state.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    _listenToSupabaseAuth();
    return const AuthState.initial();
  }

  void _listenToSupabaseAuth() {
    final sub = ref.read(supabaseClientProvider).auth.onAuthStateChange.listen((
      data,
    ) {
      final event = data.event;
      if (event == AuthChangeEvent.signedIn ||
          event == AuthChangeEvent.initialSession) {
        checkAuthStatus();
        // تحديث توكن فايربيز للإشعارات بعد تسجيل الدخول بنجاح
        PushNotificationService.updateTokenInSupabase();
      } else if (event == AuthChangeEvent.signedOut) {
        state = const AuthState.unauthenticated();
      }
    });

    ref.onDispose(() => sub.cancel());
  }

  Future<void> _execute(
    Future<Either<Failure, UserEntity?>> Function() action,
  ) async {
    state = const AuthState.loading();
    final result = await action();
    state = result.fold(
      (failure) => AuthState.error(failure.message),
      (user) => user != null
          ? AuthState.authenticated(user: user)
          : const AuthState.unauthenticated(),
    );
  }

  Future<void> _executeVoid(
    Future<Either<Failure, void>> Function() action, {
    required AuthState onSuccess,
  }) async {
    state = const AuthState.loading();
    final result = await action();
    state = result.fold(
      (failure) => AuthState.error(failure.message),
      (_) => onSuccess,
    );
  }

  Future<void> checkAuthStatus() =>
      _execute(() => ref.read(getCurrentUserUsecaseProvider)());

  /// Refreshes current user data without emitting loading state.
  /// Useful for in-app profile edits to avoid routing back to splash.
  Future<void> refreshAuthStateSilently() async {
    final previousState = state;
    final result = await ref.read(getCurrentUserUsecaseProvider)();

    state = result.fold(
      (_) => previousState,
      (user) => user != null
          ? AuthState.authenticated(user: user)
          : const AuthState.unauthenticated(),
    );
  }

  Future<void> login(String email, String password) => _execute(
    () => ref.read(loginUsecaseProvider)(
      LoginParams(email: email, password: password),
    ),
  );

  Future<void> loginWithGoogle() => _executeVoid(
    () => ref.read(loginWithGoogleUsecaseProvider)(),
    onSuccess:
        const AuthState.loading(), // Supabase handles OAuth redirect state
  );

  Future<void> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserRole role,
    required String city,
  }) => _execute(
    () => ref.read(registerUsecaseProvider)(
      RegisterParams(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
        role: role,
        city: city,
      ),
    ),
  );

  Future<void> logout() => _executeVoid(
    () => ref.read(logoutUsecaseProvider)(),
    onSuccess: const AuthState.unauthenticated(),
  );

  Future<void> resendConfirmationEmail(String email) => _executeVoid(
    () => ref.read(resendConfirmationEmailUsecaseProvider)(email),
    // Stay unauthenticated after sending the email confirmation
    onSuccess: const AuthState.unauthenticated(),
  );

  Future<void> resetPassword(String email) => _executeVoid(
    () => ref.read(resetPasswordUsecaseProvider)(email),
    // Stay unauthenticated after sending the reset link
    onSuccess: const AuthState.unauthenticated(),
  );
}
