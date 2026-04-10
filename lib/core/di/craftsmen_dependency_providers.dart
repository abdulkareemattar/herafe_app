import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/craftsmen/data/datasources/craftsmen_remote_datasource.dart';
import 'package:harafi/features/craftsmen/data/repositories/craftsmen_repository_impl.dart';
import 'package:harafi/features/craftsmen/domain/repositories/craftsmen_repository.dart';
import 'package:harafi/features/craftsmen/domain/usecases/get_craftsmen_usecase.dart';
import 'package:harafi/features/craftsmen/domain/usecases/get_craftsman_portfolio_usecase.dart';
import 'package:harafi/features/craftsmen/domain/usecases/get_craftsman_reviews_usecase.dart';

part 'craftsmen_dependency_providers.g.dart';

@riverpod
CraftsmenRemoteDataSource craftsmenRemoteDataSource(Ref ref) {
  return CraftsmenRemoteDataSourceImpl(ref.watch(supabaseClientProvider));
}

@riverpod
CraftsmenRepository craftsmenRepository(Ref ref) {
  return CraftsmenRepositoryImpl(
    remoteDataSource: ref.watch(craftsmenRemoteDataSourceProvider),
  );
}

@riverpod
GetCraftsmenUseCase getCraftsmenUseCase(Ref ref) {
  return GetCraftsmenUseCase(ref.watch(craftsmenRepositoryProvider));
}

@riverpod
GetCraftsmanPortfolioUsecase getCraftsmanPortfolioUsecase(Ref ref) {
  return GetCraftsmanPortfolioUsecase(ref.watch(craftsmenRepositoryProvider));
}

@riverpod
GetCraftsmanReviewsUsecase getCraftsmanReviewsUsecase(Ref ref) {
  return GetCraftsmanReviewsUsecase(ref.watch(craftsmenRepositoryProvider));
}
