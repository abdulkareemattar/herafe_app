import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/supabase_client.dart';
import '../../data/datasources/portfolio_remote_datasource.dart';
import '../../data/repositories/portfolio_repository_impl.dart';
import '../../domain/repositories/portfolio_repository.dart';

part 'portfolio_provider.g.dart';

@Riverpod(keepAlive: true)
PortfolioRemoteDataSource portfolioRemoteDataSource(Ref ref) {
  return PortfolioRemoteDataSourceImpl(
    supabaseClient: ref.watch(supabaseClientProvider),
  );
}

@Riverpod(keepAlive: true)
PortfolioRepository portfolioRepository(Ref ref) {
  return PortfolioRepositoryImpl(
    remoteDataSource: ref.watch(portfolioRemoteDataSourceProvider),
  );
}
