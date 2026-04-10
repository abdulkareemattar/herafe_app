import 'package:equatable/equatable.dart';

class CraftEntity extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String? iconUrl;
  final DateTime? createdAt;

  const CraftEntity({
    required this.id,
    required this.name,
    this.description,
    this.iconUrl,
    this.createdAt,
  });

  @override
  List<Object?> get props => [id, name, description, iconUrl, createdAt];
}
