// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  id: json['id'] as String,
  customerId: json['customer_id'] as String,
  craftsmanId: json['craftsman_id'] as String,
  title: json['title'] as String?,
  description: json['description'] as String,
  customerNotes: json['customer_notes'] as String?,
  craftsmanNotes: json['craftsman_notes'] as String?,
  scheduledDate: json['scheduled_date'] == null
      ? null
      : DateTime.parse(json['scheduled_date'] as String),
  quotedPrice: (json['quoted_price'] as num?)?.toDouble(),
  finalPrice: (json['final_price'] as num?)?.toDouble(),
  completionDate: json['completion_date'] == null
      ? null
      : DateTime.parse(json['completion_date'] as String),
  status: $enumDecode(
    _$OrderStatusEnumMap,
    json['status'],
    unknownValue: OrderStatus.pending,
  ),
  serviceType: $enumDecodeNullable(_$ServiceTypeEnumMap, json['service_type']),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  customer: json['customer'] as Map<String, dynamic>?,
  craftsman: json['craftsman'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customer_id': instance.customerId,
      'craftsman_id': instance.craftsmanId,
      'title': instance.title,
      'description': instance.description,
      'customer_notes': instance.customerNotes,
      'craftsman_notes': instance.craftsmanNotes,
      'scheduled_date': instance.scheduledDate?.toIso8601String(),
      'quoted_price': instance.quotedPrice,
      'final_price': instance.finalPrice,
      'completion_date': instance.completionDate?.toIso8601String(),
      'status': _$OrderStatusEnumMap[instance.status]!,
      'service_type': _$ServiceTypeEnumMap[instance.serviceType],
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'customer': instance.customer,
      'craftsman': instance.craftsman,
    };

const _$OrderStatusEnumMap = {
  OrderStatus.pending: 'pending',
  OrderStatus.accepted: 'accepted',
  OrderStatus.rejected: 'rejected',
  OrderStatus.inProgress: 'in_progress',
  OrderStatus.completed: 'completed',
  OrderStatus.cancelled: 'cancelled',
};

const _$ServiceTypeEnumMap = {
  ServiceType.remote: 'remote',
  ServiceType.onSite: 'on_site',
  ServiceType.directExecution: 'direct_execution',
};
