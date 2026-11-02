import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/enums/status_enums.dart';
import '../../domain/entities/craftsman_summary_entity.dart';

part 'craftsman_summary_model.freezed.dart';
part 'craftsman_summary_model.g.dart';

@freezed
abstract class CraftsmanSummaryModel with _$CraftsmanSummaryModel {
  const CraftsmanSummaryModel._();

  const factory CraftsmanSummaryModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'craft_id') int? craftId,
    String? bio,
    @JsonKey(name: 'price_starts') num? priceStarts,
    @JsonKey(name: 'years_exp') int? yearsExp,
    @JsonKey(name: 'is_available') @Default(true) bool isAvailable,
    @JsonKey(name: 'avg_rating') @Default(0.0) num avgRating,
    @JsonKey(name: 'total_reviews') @Default(0) int totalReviews,
    @JsonKey(
      name: 'verification_status',
      unknownEnumValue: VerificationStatus.unverified,
    )
    @Default(VerificationStatus.unverified)
    VerificationStatus verificationStatus,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    // Joined users data (profiles table)
    @JsonKey(name: 'profiles', includeToJson: false)
    Map<String, dynamic>? profileData,
    // Joined crafts data (crafts table)
    @JsonKey(name: 'crafts', includeToJson: false)
    Map<String, dynamic>? craftData,
  }) = _CraftsmanSummaryModel;

  factory CraftsmanSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$CraftsmanSummaryModelFromJson(json);

  CraftsmanSummaryEntity toEntity() {
    return CraftsmanSummaryEntity(
      id: id,
      userId: userId,
      fullName: profileData?['full_name'] as String? ?? 'مستخدم',
      avatarUrl: profileData?['avatar_url'] as String?,
      city: profileData?['city'] as String? ?? 'غير محدد',
      priceStarts: priceStarts?.toDouble() ?? 0.0,
      avgRating: avgRating.toDouble(),
      craftId: craftId,
      craftName: craftData?['name'] as String? ?? 'حرفة غير محددة',
      bio: bio,
      yearsExp: yearsExp ?? 0,
      totalReviews: totalReviews,
      isAvailable: isAvailable,
      isVerified: verificationStatus == VerificationStatus.verified,
    );
  }
}
