import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/craft_entity.dart';
import '../repositories/craft_repository.dart';

class GetActiveCraftsUsecase {
  final CraftRepository repository;

  GetActiveCraftsUsecase({required this.repository});

  Future<Either<Failure, List<CraftEntity>>> call() async {
    return await repository.getActiveCrafts();
  }
}
