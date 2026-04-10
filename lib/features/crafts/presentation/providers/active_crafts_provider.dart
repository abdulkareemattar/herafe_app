import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/supabase_client.dart';
import '../../data/datasources/craft_remote_datasource.dart';
import '../../data/repositories/craft_repository_impl.dart';
import '../../domain/entities/craft_entity.dart';
import '../../domain/repositories/craft_repository.dart';
import '../../domain/usecases/get_active_crafts_usecase.dart';

part 'active_crafts_provider.g.dart';

@Riverpod(keepAlive: true)
CraftRemoteDataSource craftRemoteDataSource(Ref ref) {
  return CraftRemoteDataSourceImpl(
    supabaseClient: ref.watch(supabaseClientProvider),
  );
}

@Riverpod(keepAlive: true)
CraftRepository craftRepository(Ref ref) {
  return CraftRepositoryImpl(
    remoteDataSource: ref.watch(craftRemoteDataSourceProvider),
  );
}

@Riverpod(keepAlive: true)
GetActiveCraftsUsecase getActiveCraftsUsecase(Ref ref) {
  return GetActiveCraftsUsecase(repository: ref.watch(craftRepositoryProvider));
}

@riverpod
class ActiveCrafts extends _$ActiveCrafts {
  @override
  FutureOr<List<CraftEntity>> build() async {
    final usecase = ref.watch(getActiveCraftsUsecaseProvider);
    final result = await usecase();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (crafts) => crafts,
    );
  }
}
