import 'package:equatable/equatable.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

class UserEntity extends Equatable {
  final String id;
  final String phone;
  final String? fullName;
  final String? avatarUrl;
  final UserRole role;
  final bool isActive;
  final bool hasCraftsmanProfile;

  const UserEntity({
    required this.id,
    required this.phone,
    this.fullName,
    this.avatarUrl,
    required this.role,
    this.isActive = true,
    this.hasCraftsmanProfile = false,
  });

  @override
  List<Object?> get props => [
    id,
    phone,
    fullName,
    avatarUrl,
    role,
    isActive,
    hasCraftsmanProfile,
  ];
}
