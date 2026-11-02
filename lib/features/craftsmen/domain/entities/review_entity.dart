import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final String id;
  final String craftsmanId;
  final String customerId;
  final String customerName;
  final String? customerAvatarUrl;
  final int rating;
  final String? comment;
  final DateTime? createdAt;

  const ReviewEntity({
    required this.id,
    required this.craftsmanId,
    required this.customerId,
    required this.customerName,
    this.customerAvatarUrl,
    required this.rating,
    this.comment,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    craftsmanId,
    customerId,
    customerName,
    customerAvatarUrl,
    rating,
    comment,
    createdAt,
  ];
}
