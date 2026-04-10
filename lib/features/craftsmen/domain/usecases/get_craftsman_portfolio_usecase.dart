import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/portfolio_item_entity.dart';
import '../repositories/craftsmen_repository.dart';

class GetCraftsmanPortfolioUsecase {
  final CraftsmenRepository repository;

  GetCraftsmanPortfolioUsecase(this.repository);

  Future<Either<Failure, List<PortfolioItemEntity>>> call(String craftsmanId) {
    return repository.getPortfolioItems(craftsmanId);
  }
}
