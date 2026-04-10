import 'dart:io';

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/portfolio_item_entity.dart';

abstract class PortfolioRepository {
  Future<Either<Failure, PortfolioItemEntity>> addPortfolioItem({
    required String craftsmanId,
    required File imageFile,
    String? description,
  });
}
