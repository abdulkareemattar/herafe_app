import 'package:dartz/dartz.dart';

import 'package:harafi/core/errors/failures.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../craftsmen/domain/entities/craftsman_profile_entity.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';
import '../models/profile_model.dart';
import '../../../craftsmen/data/models/craftsman_profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, ProfileEntity>> getProfile(String id) async {
    try {
      final model = await remoteDataSource.getProfile(id);
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> updateProfile(
    ProfileEntity profile,
  ) async {
    try {
      // In a real scenario, map entity -> model. Here we'll cast or build manually
      // Assuming ProfileModel contains required fromEntity constructor if needed.
      // But because model has fromJson and entity is different, we can just do:
      final model = ProfileModel(
        id: profile.id,
        fullName: profile.fullName,
        phone: profile.phone,
        avatarUrl: profile.avatarUrl,
        role: profile.role,
        createdAt: profile.createdAt,
      );
      final updatedModel = await remoteDataSource.updateProfile(model);
      return Right(updatedModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CraftsmanProfileEntity>> getCraftsmanProfile(
    String userId,
  ) async {
    try {
      final model = await remoteDataSource.getCraftsmanProfile(userId);
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CraftsmanProfileEntity>> createCraftsmanProfile(
    CraftsmanProfileEntity profile,
  ) async {
    try {
      final model = CraftsmanProfileModel(
        id: profile.id,
        userId: profile.userId,
        craftId: profile.craftId,
        bio: profile.bio,
        priceStarts: profile.priceStarts,
        yearsExp: profile.yearsExp,
        isAvailable: profile.isAvailable,
        avgRating: profile.avgRating,
        totalReviews: profile.totalReviews,
        verificationStatus: profile.verificationStatus,
        createdAt: profile.createdAt,
      );
      final newModel = await remoteDataSource.createCraftsmanProfile(model);
      return Right(newModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CraftsmanProfileEntity>> updateCraftsmanProfile(
    CraftsmanProfileEntity profile,
  ) async {
    try {
      final model = CraftsmanProfileModel(
        id: profile.id,
        userId: profile.userId,
        craftId: profile.craftId,
        bio: profile.bio,
        priceStarts: profile.priceStarts,
        yearsExp: profile.yearsExp,
        isAvailable: profile.isAvailable,
        avgRating: profile.avgRating,
        totalReviews: profile.totalReviews,
        verificationStatus: profile.verificationStatus,
        createdAt: profile.createdAt,
      );
      final updatedModel = await remoteDataSource.updateCraftsmanProfile(model);
      return Right(updatedModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
