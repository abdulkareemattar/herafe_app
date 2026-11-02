import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_entity.freezed.dart';

@freezed
abstract class ReviewEntity with _$ReviewEntity {
  const factory ReviewEntity({
    required String id,
    required String craftsmanId,
    required String customerId,
    required int rating,
    String? comment,
    required DateTime createdAt,
  }) = _ReviewEntity;
}
