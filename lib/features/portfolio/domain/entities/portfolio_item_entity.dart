import 'package:equatable/equatable.dart';

class PortfolioItemEntity extends Equatable {
  final String id;
  final String craftsmanId;
  final String imageUrl;
  final String? description;
  final DateTime createdAt;

  const PortfolioItemEntity({
    required this.id,
    required this.craftsmanId,
    required this.imageUrl,
    this.description,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    craftsmanId,
    imageUrl,
    description,
    createdAt,
  ];
}
