import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/reviews/data/datasources/reviews_remote_datasource.dart';
import 'package:harafi/features/reviews/data/repositories/reviews_repository_impl.dart';
import 'package:harafi/features/reviews/domain/repositories/reviews_repository.dart';
import 'package:harafi/features/reviews/domain/usecases/add_review_usecase.dart';

part 'reviews_dependency_providers.g.dart';

@riverpod
ReviewsRemoteDataSource reviewsRemoteDataSource(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return ReviewsRemoteDataSourceImpl(supabaseClient);
}

@riverpod
ReviewsRepository reviewsRepository(Ref ref) {
  final remoteDataSource = ref.watch(reviewsRemoteDataSourceProvider);
  return ReviewsRepositoryImpl(remoteDataSource: remoteDataSource);
}

@riverpod
AddReviewUseCase addReviewUseCase(Ref ref) {
  final repository = ref.watch(reviewsRepositoryProvider);
  return AddReviewUseCase(repository);
}
