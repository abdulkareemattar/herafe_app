import 'package:harafi/core/errors/exceptions.dart';
import 'package:harafi/features/reviews/data/models/review_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class ReviewsRemoteDataSource {
	Future<void> addReview(ReviewModel review);
}

class ReviewsRemoteDataSourceImpl implements ReviewsRemoteDataSource {
	final SupabaseClient supabaseClient;

	ReviewsRemoteDataSourceImpl(this.supabaseClient);

	@override
	Future<void> addReview(ReviewModel review) async {
		try {
			await supabaseClient.from('reviews').insert(review.toJson());
		} on PostgrestException catch (e) {
			throw ServerException(e.message);
		} catch (e) {
			throw ServerException(e.toString());
		}
	}
}
