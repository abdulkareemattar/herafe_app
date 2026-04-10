import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/portfolio_item_model.dart';

abstract class PortfolioRemoteDataSource {
  Future<PortfolioItemModel> addPortfolioItem({
    required String craftsmanId,
    required File imageFile,
    String? description,
  });
}

class PortfolioRemoteDataSourceImpl implements PortfolioRemoteDataSource {
  final SupabaseClient supabaseClient;

  PortfolioRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<PortfolioItemModel> addPortfolioItem({
    required String craftsmanId,
    required File imageFile,
    String? description,
  }) async {
    try {
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${imageFile.path.split('/').last}';
      final storagePath = '$craftsmanId/$fileName';

      // 1. Upload to Supabase Storage bucket 'portfolios'
      await supabaseClient.storage
          .from('portfolios')
          .upload(storagePath, imageFile);

      // 2. Get Public URL
      final imageUrl = supabaseClient.storage
          .from('portfolios')
          .getPublicUrl(storagePath);

      // 3. Insert record into database
      final response = await supabaseClient
          .from('portfolio_items')
          .insert({
            'craftsman_id': craftsmanId,
            'image_url': imageUrl,
            'description': description,
          })
          .select()
          .single();

      return PortfolioItemModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } on StorageException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
