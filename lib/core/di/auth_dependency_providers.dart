import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:harafi/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:harafi/features/auth/domain/repositories/auth_repository.dart';
import 'package:harafi/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:harafi/features/auth/domain/usecases/login_usecase.dart';
import 'package:harafi/features/auth/domain/usecases/logout_usecase.dart';
import 'package:harafi/features/auth/domain/usecases/register_usecase.dart';
import 'package:harafi/features/auth/domain/usecases/resend_confirmation_email_usecase.dart';
import 'package:harafi/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:harafi/features/auth/domain/usecases/login_with_google_usecase.dart';

part 'auth_dependency_providers.g.dart';

@Riverpod(keepAlive: true)
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return AuthRemoteDataSourceImpl(supabaseClient);
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource);
}

@Riverpod(keepAlive: true)
LoginUsecase loginUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginUsecase(repository);
}

@Riverpod(keepAlive: true)
RegisterUsecase registerUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return RegisterUsecase(repository);
}

@Riverpod(keepAlive: true)
LogoutUsecase logoutUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LogoutUsecase(repository);
}

@Riverpod(keepAlive: true)
ResendConfirmationEmailUsecase resendConfirmationEmailUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return ResendConfirmationEmailUsecase(repository);
}

@Riverpod(keepAlive: true)
ResetPasswordUsecase resetPasswordUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return ResetPasswordUsecase(repository);
}

@Riverpod(keepAlive: true)
LoginWithGoogleUsecase loginWithGoogleUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginWithGoogleUsecase(repository);
}

@Riverpod(keepAlive: true)
GetCurrentUserUsecase getCurrentUserUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return GetCurrentUserUsecase(repository);
}
