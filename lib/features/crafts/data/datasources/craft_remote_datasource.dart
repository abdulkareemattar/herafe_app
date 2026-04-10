import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/craft_model.dart';

abstract class CraftRemoteDataSource {
  Future<List<CraftModel>> getActiveCrafts();
}

class CraftRemoteDataSourceImpl implements CraftRemoteDataSource {
  final SupabaseClient supabaseClient;

  CraftRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<List<CraftModel>> getActiveCrafts() async {
    try {
      final response = await supabaseClient
          .from('crafts')
          .select()
          .order('name', ascending: true);

      return (response as List).map((e) => CraftModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
