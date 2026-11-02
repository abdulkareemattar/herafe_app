import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:harafi/core/di/reviews_dependency_providers.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/orders/presentation/providers/customer/customer_order_notifier.dart';
import 'package:harafi/features/reviews/domain/entities/review_entity.dart';

part 'reviews_provider.g.dart';

@riverpod
class SubmitReview extends _$SubmitReview {
	@override
	AsyncValue<void> build() => const AsyncData(null);

	Future<void> submitReview({
		required String craftsmanId,
		required double rating,
		required String comment,
	}) async {
		state = const AsyncLoading();

		final authState = ref.read(authProvider);
		final customerId = authState.maybeWhen(
			authenticated: (user, _) => user.id,
			orElse: () => null,
		);

		if (customerId == null) {
			state = AsyncValue.error('يرجى تسجيل الدخول أولاً', StackTrace.current);
			return;
		}

		final review = ReviewEntity(
			id: const Uuid().v4(),
			craftsmanId: craftsmanId,
			customerId: customerId,
			rating: rating.round().clamp(1, 5),
			comment: comment.trim().isEmpty ? null : comment.trim(),
			createdAt: DateTime.now(),
		);

		final useCase = ref.read(addReviewUseCaseProvider);
		final result = await useCase.call(review);

		state = result.fold(
			(failure) => AsyncValue.error(failure.message, StackTrace.current),
			(_) {
				ref.invalidate(customerOrderNotifierProvider);
				return const AsyncData(null);
			},
		);
	}
}
