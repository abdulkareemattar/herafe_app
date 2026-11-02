import 'package:equatable/equatable.dart';
import '../../../../core/enums/status_enums.dart';

class CraftsmanProfileEntity extends Equatable {
  final String id;
  final String userId;
  final int? craftId;
  final String? craftName;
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
    this.craftName,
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

  CraftsmanProfileEntity copyWith({
    String? id,
    String? userId,
    int? craftId,
    String? craftName,
    String? bio,
    String? city,
    double? priceStarts,
    int? yearsExp,
    bool? isAvailable,
    double? avgRating,
    int? totalReviews,
    VerificationStatus? verificationStatus,
    DateTime? createdAt,
  }) {
    return CraftsmanProfileEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      craftId: craftId ?? this.craftId,
      craftName: craftName ?? this.craftName,
      bio: bio ?? this.bio,
      city: city ?? this.city,
      priceStarts: priceStarts ?? this.priceStarts,
      yearsExp: yearsExp ?? this.yearsExp,
      isAvailable: isAvailable ?? this.isAvailable,
      avgRating: avgRating ?? this.avgRating,
      totalReviews: totalReviews ?? this.totalReviews,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    craftId,
    craftName,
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
