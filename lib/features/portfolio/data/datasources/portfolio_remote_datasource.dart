import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/portfolio_item_model.dart';

abstract class PortfolioRemoteDataSource {
  Future<List<PortfolioItemModel>> getPortfolioItems({
    required String craftsmanId,
  });

  Future<PortfolioItemModel> addPortfolioItem({
    required String craftsmanId,
    required File imageFile,
    String? description,
  });

  Future<void> deletePortfolioItem({
    required String craftsmanId,
    required String portfolioItemId,
  });
}

class PortfolioRemoteDataSourceImpl implements PortfolioRemoteDataSource {
  final SupabaseClient supabaseClient;

  PortfolioRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<List<PortfolioItemModel>> getPortfolioItems({
    required String craftsmanId,
  }) async {
    try {
      final response = await supabaseClient
          .from('portfolio_items')
          .select('id, craftsman_id, image_url, description, created_at')
          .eq('craftsman_id', craftsmanId)
          .order('created_at', ascending: false);

      return response
          .whereType<Map>()
          .map(
            (item) => PortfolioItemModel.fromJson(
              item.map<String, dynamic>(
                (key, value) => MapEntry('$key', value),
              ),
            ),
          )
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } on StorageException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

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

  @override
  Future<void> deletePortfolioItem({
    required String craftsmanId,
    required String portfolioItemId,
  }) async {
    try {
      final portfolioRecord = await supabaseClient
          .from('portfolio_items')
          .select('image_url')
          .eq('id', portfolioItemId)
          .eq('craftsman_id', craftsmanId)
          .maybeSingle();

      await supabaseClient
          .from('portfolio_items')
          .delete()
          .eq('id', portfolioItemId)
          .eq('craftsman_id', craftsmanId);

      final imageUrl = portfolioRecord?['image_url']?.toString();
      final storagePath = _extractStoragePath(imageUrl);
      if (storagePath != null && storagePath.isNotEmpty) {
        await supabaseClient.storage.from('portfolios').remove([storagePath]);
      }
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } on StorageException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  String? _extractStoragePath(String? imageUrl) {
    if (imageUrl == null || imageUrl.trim().isEmpty) {
      return null;
    }

    final value = imageUrl.trim();
    if (!value.startsWith('http')) {
      return value;
    }

    final uri = Uri.tryParse(value);
    if (uri == null) {
      return null;
    }

    const marker = '/storage/v1/object/public/portfolios/';
    final index = uri.path.indexOf(marker);
    if (index == -1) {
      return null;
    }

    final rawPath = uri.path.substring(index + marker.length);
    return Uri.decodeComponent(rawPath);
  }
}
