import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/profile/data/datasources/craftsman_analytics_remote_datasource.dart';
import 'package:harafi/features/profile/data/repositories/craftsman_analytics_repository_impl.dart';
import 'package:harafi/features/profile/domain/repositories/craftsman_analytics_repository.dart';
import 'package:harafi/features/profile/domain/usecases/get_craftsman_analytics_usecase.dart';

part 'craftsman_analytics_dependency_providers.g.dart';

@Riverpod(keepAlive: true)
CraftsmanAnalyticsRemoteDataSource craftsmanAnalyticsRemoteDataSource(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return CraftsmanAnalyticsRemoteDataSourceImpl(supabaseClient: supabaseClient);
}

@Riverpod(keepAlive: true)
CraftsmanAnalyticsRepository craftsmanAnalyticsRepository(Ref ref) {
  final remoteDataSource = ref.watch(
    craftsmanAnalyticsRemoteDataSourceProvider,
  );
  return CraftsmanAnalyticsRepositoryImpl(remoteDataSource: remoteDataSource);
}

@Riverpod(keepAlive: true)
GetCraftsmanAnalyticsUseCase getCraftsmanAnalyticsUseCase(Ref ref) {
  final repository = ref.watch(craftsmanAnalyticsRepositoryProvider);
  return GetCraftsmanAnalyticsUseCase(repository);
}
