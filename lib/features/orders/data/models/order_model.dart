import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/enums/status_enums.dart';
import '../../../../core/enums/service_type_enum.dart';
import '../../domain/entities/order_entity.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
abstract class OrderModel with _$OrderModel {
  const OrderModel._();

  const factory OrderModel({
    required String id,
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(name: 'craftsman_id') required String craftsmanId,
    String? title,
    required String description,
    @JsonKey(name: 'customer_notes') String? customerNotes,
    @JsonKey(name: 'craftsman_notes') String? craftsmanNotes,
    @JsonKey(name: 'scheduled_date') DateTime? scheduledDate,
    @JsonKey(name: 'quoted_price') double? quotedPrice,
    @JsonKey(name: 'final_price') double? finalPrice,
    @JsonKey(name: 'completion_date') DateTime? completionDate,
    @JsonKey(unknownEnumValue: OrderStatus.pending) required OrderStatus status,
    @JsonKey(name: 'service_type') ServiceType? serviceType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    // Add relation fields
    @JsonKey(name: 'customer') Map<String, dynamic>? customer,
    @JsonKey(name: 'craftsman') Map<String, dynamic>? craftsman,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  OrderEntity toEntity() {
    return OrderEntity(
      id: id,
      customerId: customerId,
      customerName: customer?['full_name'] as String?,
      customerAvatarUrl: customer?['avatar_url'] as String?,
      craftsmanId: craftsmanId,
      craftsmanName: craftsman?['full_name'] as String?,
      craftsmanAvatarUrl: craftsman?['avatar_url'] as String?,
      title: title,
      description: description,
      customerNotes: customerNotes,
      craftsmanNotes: craftsmanNotes,
      scheduledDate: scheduledDate,
      quotedPrice: quotedPrice,
      finalPrice: finalPrice,
      completionDate: completionDate,
      status: status,
      serviceType: serviceType,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
