import 'package:equatable/equatable.dart';

class CraftsmanSummaryEntity extends Equatable {
  final String id;
  final String userId;
  final String fullName;
  final String? avatarUrl;
  final String city;
  final double priceStarts;
  final double avgRating;
  final int? craftId;
  final String? craftName;
  final String? bio;
  final int? yearsExp;
  final int totalReviews;
  final bool isAvailable;
  final bool isVerified;

  const CraftsmanSummaryEntity({
    required this.id,
    required this.userId,
    required this.fullName,
    this.avatarUrl,
    required this.city,
    required this.priceStarts,
    required this.avgRating,
    this.craftId,
    this.craftName,
    this.bio,
    this.yearsExp,
    this.totalReviews = 0,
    this.isAvailable = true,
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    fullName,
    avatarUrl,
    city,
    priceStarts,
    avgRating,
    craftId,
    craftName,
    bio,
    yearsExp,
    totalReviews,
    isAvailable,
    isVerified,
  ];
}
