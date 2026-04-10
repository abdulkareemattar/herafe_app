import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/failures.dart';
import '../../../craftsmen/domain/entities/craftsman_profile_entity.dart';
import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileEntity>> getProfile(String id);
  Future<Either<Failure, ProfileEntity>> updateProfile(ProfileEntity profile);

  Future<Either<Failure, CraftsmanProfileEntity>> getCraftsmanProfile(
    String userId,
  );
  Future<Either<Failure, CraftsmanProfileEntity>> createCraftsmanProfile(
    CraftsmanProfileEntity profile,
  );
  Future<Either<Failure, CraftsmanProfileEntity>> updateCraftsmanProfile(
    CraftsmanProfileEntity profile,
  );
}
