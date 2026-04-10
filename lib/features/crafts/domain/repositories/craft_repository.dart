import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/craft_entity.dart';

abstract class CraftRepository {
  Future<Either<Failure, List<CraftEntity>>> getActiveCrafts();
}
