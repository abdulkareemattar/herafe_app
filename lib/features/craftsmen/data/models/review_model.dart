import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/review_entity.dart';

part 'review_model.freezed.dart';
part 'review_model.g.dart';

@freezed
abstract class ReviewModel with _$ReviewModel {
  const ReviewModel._();

  const factory ReviewModel({
    required String id,
    @JsonKey(name: 'craftsman_id') required String craftsmanId,
    @JsonKey(name: 'customer_id') required String customerId,
    required num rating,
    String? comment,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    // Expected relation with profiles block
    @JsonKey(name: 'profiles') Map<String, dynamic>? profiles,
  }) = _ReviewModel;

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  ReviewEntity toEntity() {
    return ReviewEntity(
      id: id,
      craftsmanId: craftsmanId,
      customerId: customerId,
      customerName: profiles?['full_name'] as String? ?? 'مستخدم غير معروف',
      customerAvatarUrl: profiles?['avatar_url'] as String?,
      rating: rating.toInt(),
      comment: comment,
      createdAt: createdAt,
    );
  }
}
