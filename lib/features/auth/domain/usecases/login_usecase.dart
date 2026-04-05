import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/features/auth/domain/entities/user_entity.dart';
import 'package:harafi/features/auth/domain/repositories/auth_repository.dart';

class LoginParams {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});
}

class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase(this.repository);

  Future<Either<Failure, UserEntity>> call(LoginParams params) {
    return repository.login(email: params.email, password: params.password);
  }
}
