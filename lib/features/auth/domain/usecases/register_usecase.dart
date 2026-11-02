import 'package:dartz/dartz.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/features/auth/domain/entities/user_entity.dart';
import 'package:harafi/features/auth/domain/repositories/auth_repository.dart';

class RegisterParams {
  final String email;
  final String password;
  final String fullName;
  final String phone;
  final UserRole role;
  final String city;

  const RegisterParams({
    required this.email,
    required this.password,
    required this.fullName,
    required this.phone,
    required this.role,
    required this.city,
  });
}

class RegisterUsecase {
  final AuthRepository repository;

  RegisterUsecase(this.repository);

  Future<Either<Failure, UserEntity>> call(RegisterParams params) {
    return repository.register(
      email: params.email,
      password: params.password,
      fullName: params.fullName,
      phone: params.phone,
      role: params.role,
      city: params.city,
    );
  }
}
