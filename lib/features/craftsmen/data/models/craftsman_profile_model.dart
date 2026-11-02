import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/enums/status_enums.dart';
import '../../domain/entities/craftsman_profile_entity.dart';

part 'craftsman_profile_model.freezed.dart';
part 'craftsman_profile_model.g.dart';

@freezed
abstract class CraftsmanProfileModel with _$CraftsmanProfileModel {
  const CraftsmanProfileModel._();

  const factory CraftsmanProfileModel({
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
    // Joined profile data
    @JsonKey(name: 'profiles', includeToJson: false)
    Map<String, dynamic>? profileData,
    @JsonKey(name: 'crafts', includeToJson: false)
    Map<String, dynamic>? craftData,
  }) = _CraftsmanProfileModel;

  factory CraftsmanProfileModel.fromJson(Map<String, dynamic> json) =>
      _$CraftsmanProfileModelFromJson(json);

  CraftsmanProfileEntity toEntity() {
    return CraftsmanProfileEntity(
      id: id,
      userId: userId,
      craftId: craftId,
      craftName: craftData?['name'] as String?,
      bio: bio,
      city: profileData?['city'] as String? ?? 'غير محدد',
      priceStarts: priceStarts?.toDouble() ?? 0.0,
      yearsExp: yearsExp ?? 0,
      isAvailable: isAvailable,
      avgRating: avgRating.toDouble(),
      totalReviews: totalReviews,
      verificationStatus: verificationStatus,
      createdAt: createdAt,
    );
  }
}
