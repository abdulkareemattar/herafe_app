import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/features/auth/domain/repositories/auth_repository.dart';

class LoginWithGoogleUsecase {
  final AuthRepository repository;

  LoginWithGoogleUsecase(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.loginWithGoogle();
  }
}
