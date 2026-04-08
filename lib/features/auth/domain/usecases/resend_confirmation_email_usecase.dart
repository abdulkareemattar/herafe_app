import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/features/auth/domain/repositories/auth_repository.dart';

class ResendConfirmationEmailUsecase {
  final AuthRepository repository;

  ResendConfirmationEmailUsecase(this.repository);

  Future<Either<Failure, void>> call(String email) {
    return repository.resendConfirmationEmail(email: email);
  }
}
