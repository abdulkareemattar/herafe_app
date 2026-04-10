import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:harafi/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:harafi/features/profile/domain/repositories/profile_repository.dart';

part 'profile_dependency_providers.g.dart';

@Riverpod(keepAlive: true)
ProfileRemoteDataSource profileRemoteDataSource(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return ProfileRemoteDataSourceImpl(supabaseClient: supabaseClient);
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) {
  final remoteDataSource = ref.watch(profileRemoteDataSourceProvider);
  return ProfileRepositoryImpl(remoteDataSource: remoteDataSource);
}
