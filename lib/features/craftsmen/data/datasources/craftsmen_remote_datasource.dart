import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/craftsman_summary_model.dart';
import '../models/portfolio_item_model.dart';
import '../models/review_model.dart';

abstract class CraftsmenRemoteDataSource {
  Future<List<CraftsmanSummaryModel>> getCraftsmen({
    String? searchQuery,
    int? craftId,
    String? city,
    double? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  });

  Future<List<PortfolioItemModel>> getPortfolioItems(String craftsmanId);
  Future<List<ReviewModel>> getReviews(String craftsmanId);
}

class CraftsmenRemoteDataSourceImpl implements CraftsmenRemoteDataSource {
  final SupabaseClient supabaseClient;

  CraftsmenRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<List<CraftsmanSummaryModel>> getCraftsmen({
    String? searchQuery,
    int? craftId,
    String? city,
    double? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  }) async {
    try {
      var query = supabaseClient
          .from('craftsman_profiles')
          .select('*, profiles(*), crafts:craft_id(*)');

      if (searchQuery != null && searchQuery.isNotEmpty) {
        query = query.ilike('profiles.full_name', '%$searchQuery%');
      }
      if (craftId != null && craftId > 0) {
        query = query.eq('craft_id', craftId);
      }
      if (city != null && city.isNotEmpty) {
        query = query.eq('profiles.city', city);
      }
      if (minRating != null && minRating > 0) {
        query = query.gte('avg_rating', minRating);
      }
      if (onlyAvailable != null && onlyAvailable) {
        query = query.eq('is_available', true);
      }
      if (onlyVerified != null && onlyVerified) {
        query = query.inFilter('verification_status', ['verified']);
      }

      final response = await query
          .order('avg_rating', ascending: false)
          .order('total_reviews', ascending: false)
          .limit(50);

      return (response as List)
          .map((e) => CraftsmanSummaryModel.fromJson(e))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<PortfolioItemModel>> getPortfolioItems(String craftsmanId) async {
    try {
      final response = await supabaseClient
          .from('portfolio_items')
          .select()
          .eq('craftsman_id', craftsmanId)
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => PortfolioItemModel.fromJson(e))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ReviewModel>> getReviews(String craftsmanId) async {
    try {
      final response = await supabaseClient
          .from('reviews')
          .select('*, profiles!reviews_customer_id_fkey(full_name, avatar_url)')
          .eq('craftsman_id', craftsmanId)
          .order('created_at', ascending: false);

      return (response as List).map((e) => ReviewModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
