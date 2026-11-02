import 'package:equatable/equatable.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String fullName;
  final String? phone;
  final String? avatarUrl;
  final UserRole role;
  final DateTime createdAt;

  const ProfileEntity({
    required this.id,
    required this.fullName,
    this.phone,
    this.avatarUrl,
    required this.role,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, fullName, phone, avatarUrl, role, createdAt];
}
