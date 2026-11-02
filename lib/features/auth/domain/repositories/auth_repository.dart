import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:harafi/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserRole role,
    required String city,
  });

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, void>> resendConfirmationEmail({
    required String email,
  });

  Future<Either<Failure, void>> resetPassword({required String email});

  Future<Either<Failure, void>> loginWithGoogle();

  Future<Either<Failure, UserEntity?>> getCurrentUser();
}
