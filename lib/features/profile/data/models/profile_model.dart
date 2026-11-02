import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import '../../domain/entities/profile_entity.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
abstract class ProfileModel with _$ProfileModel {
  const ProfileModel._();

  const factory ProfileModel({
    required String id,
    @JsonKey(name: 'full_name') required String fullName,
    String? phone,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(unknownEnumValue: UserRole.customer) required UserRole role,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  ProfileEntity toEntity() {
    return ProfileEntity(
      id: id,
      fullName: fullName,
      phone: phone,
      avatarUrl: avatarUrl,
      role: role,
      createdAt: createdAt,
    );
  }
}
