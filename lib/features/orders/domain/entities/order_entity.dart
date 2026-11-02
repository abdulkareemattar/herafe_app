import 'package:equatable/equatable.dart';
import '../../../../core/enums/status_enums.dart';
import '../../../../core/enums/service_type_enum.dart';

class OrderEntity extends Equatable {
  final String id;
  final String customerId;
  final String? customerName;
  final String? customerAvatarUrl;
  final String? customerPhone;
  final String? customerWhatsapp;
  final String craftsmanId;
  final String? craftsmanName;
  final String? craftsmanAvatarUrl;
  final String? craftsmanPhone;
  final num? craftsmanAvgRating;
  final int? craftsmanTotalReviews;
  final String? craftsmanVerificationStatus;
  final String? craftsmanCraftName;
  final String? title;
  final String description;
  final String? customerNotes;
  final String? craftsmanNotes;
  final DateTime? scheduledDate;
  final double? quotedPrice;
  final double? finalPrice;
  final DateTime? completionDate;
  final OrderStatus status;
  final ServiceType? serviceType;
  final DateTime createdAt;
  final DateTime updatedAt;

  const OrderEntity({
    required this.id,
    required this.customerId,
    this.customerName,
    this.customerAvatarUrl,
    this.customerPhone,
    this.customerWhatsapp,
    required this.craftsmanId,
    this.craftsmanName,
    this.craftsmanAvatarUrl,
    this.craftsmanPhone,
    this.craftsmanAvgRating,
    this.craftsmanTotalReviews,
    this.craftsmanVerificationStatus,
    this.craftsmanCraftName,
    this.title,
    required this.description,
    this.customerNotes,
    this.craftsmanNotes,
    this.scheduledDate,
    this.quotedPrice,
    this.finalPrice,
    this.completionDate,
    required this.status,
    this.serviceType,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    customerId,
    customerName,
    customerAvatarUrl,
    customerPhone,
    customerWhatsapp,
    craftsmanId,
    craftsmanName,
    craftsmanAvatarUrl,
    craftsmanPhone,
    craftsmanAvgRating,
    craftsmanTotalReviews,
    craftsmanVerificationStatus,
    craftsmanCraftName,
    title,
    description,
    customerNotes,
    craftsmanNotes,
    scheduledDate,
    quotedPrice,
    finalPrice,
    completionDate,
    status,
    serviceType,
    createdAt,
    updatedAt,
  ];
}
