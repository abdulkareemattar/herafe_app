import 'package:equatable/equatable.dart';
import '../../../../core/enums/status_enums.dart';

class CraftsmanProfileEntity extends Equatable {
  final String id;
  final String userId;
  final int? craftId;
  final String? bio;
  final String city;
  final double priceStarts;
  final int yearsExp;
  final bool isAvailable;
  final double avgRating;
  final int totalReviews;
  final VerificationStatus verificationStatus;
  final DateTime createdAt;

  const CraftsmanProfileEntity({
    required this.id,
    required this.userId,
    this.craftId,
    this.bio,
    required this.city,
    required this.priceStarts,
    required this.yearsExp,
    this.isAvailable = true,
    this.avgRating = 0.0,
    this.totalReviews = 0,
    required this.verificationStatus,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    craftId,
    bio,
    city,
    priceStarts,
    yearsExp,
    isAvailable,
    avgRating,
    totalReviews,
    verificationStatus,
    createdAt,
  ];
}
