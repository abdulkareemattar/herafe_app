// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderModel {

 String get id;@JsonKey(name: 'customer_id') String get customerId;@JsonKey(name: 'craftsman_id') String get craftsmanId; String? get title; String get description;@JsonKey(name: 'customer_notes') String? get customerNotes;@JsonKey(name: 'craftsman_notes') String? get craftsmanNotes;@JsonKey(name: 'scheduled_date') DateTime? get scheduledDate;@JsonKey(name: 'quoted_price') double? get quotedPrice;@JsonKey(name: 'final_price') double? get finalPrice;@JsonKey(name: 'completion_date') DateTime? get completionDate;@JsonKey(unknownEnumValue: OrderStatus.pending) OrderStatus get status;@JsonKey(name: 'service_type') ServiceType? get serviceType;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;// Add relation fields
@JsonKey(name: 'customer', includeToJson: false) Map<String, dynamic>? get customer;@JsonKey(name: 'craftsman', includeToJson: false) Map<String, dynamic>? get craftsman;
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderModelCopyWith<OrderModel> get copyWith => _$OrderModelCopyWithImpl<OrderModel>(this as OrderModel, _$identity);

  /// Serializes this OrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.craftsmanId, craftsmanId) || other.craftsmanId == craftsmanId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.customerNotes, customerNotes) || other.customerNotes == customerNotes)&&(identical(other.craftsmanNotes, craftsmanNotes) || other.craftsmanNotes == craftsmanNotes)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.quotedPrice, quotedPrice) || other.quotedPrice == quotedPrice)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.completionDate, completionDate) || other.completionDate == completionDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.customer, customer)&&const DeepCollectionEquality().equals(other.craftsman, craftsman));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerId,craftsmanId,title,description,customerNotes,craftsmanNotes,scheduledDate,quotedPrice,finalPrice,completionDate,status,serviceType,createdAt,updatedAt,const DeepCollectionEquality().hash(customer),const DeepCollectionEquality().hash(craftsman));

@override
String toString() {
  return 'OrderModel(id: $id, customerId: $customerId, craftsmanId: $craftsmanId, title: $title, description: $description, customerNotes: $customerNotes, craftsmanNotes: $craftsmanNotes, scheduledDate: $scheduledDate, quotedPrice: $quotedPrice, finalPrice: $finalPrice, completionDate: $completionDate, status: $status, serviceType: $serviceType, createdAt: $createdAt, updatedAt: $updatedAt, customer: $customer, craftsman: $craftsman)';
}


}

/// @nodoc
abstract mixin class $OrderModelCopyWith<$Res>  {
  factory $OrderModelCopyWith(OrderModel value, $Res Function(OrderModel) _then) = _$OrderModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'craftsman_id') String craftsmanId, String? title, String description,@JsonKey(name: 'customer_notes') String? customerNotes,@JsonKey(name: 'craftsman_notes') String? craftsmanNotes,@JsonKey(name: 'scheduled_date') DateTime? scheduledDate,@JsonKey(name: 'quoted_price') double? quotedPrice,@JsonKey(name: 'final_price') double? finalPrice,@JsonKey(name: 'completion_date') DateTime? completionDate,@JsonKey(unknownEnumValue: OrderStatus.pending) OrderStatus status,@JsonKey(name: 'service_type') ServiceType? serviceType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'customer', includeToJson: false) Map<String, dynamic>? customer,@JsonKey(name: 'craftsman', includeToJson: false) Map<String, dynamic>? craftsman
});




}
/// @nodoc
class _$OrderModelCopyWithImpl<$Res>
    implements $OrderModelCopyWith<$Res> {
  _$OrderModelCopyWithImpl(this._self, this._then);

  final OrderModel _self;
  final $Res Function(OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? customerId = null,Object? craftsmanId = null,Object? title = freezed,Object? description = null,Object? customerNotes = freezed,Object? craftsmanNotes = freezed,Object? scheduledDate = freezed,Object? quotedPrice = freezed,Object? finalPrice = freezed,Object? completionDate = freezed,Object? status = null,Object? serviceType = freezed,Object? createdAt = null,Object? updatedAt = null,Object? customer = freezed,Object? craftsman = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,craftsmanId: null == craftsmanId ? _self.craftsmanId : craftsmanId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,customerNotes: freezed == customerNotes ? _self.customerNotes : customerNotes // ignore: cast_nullable_to_non_nullable
as String?,craftsmanNotes: freezed == craftsmanNotes ? _self.craftsmanNotes : craftsmanNotes // ignore: cast_nullable_to_non_nullable
as String?,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,quotedPrice: freezed == quotedPrice ? _self.quotedPrice : quotedPrice // ignore: cast_nullable_to_non_nullable
as double?,finalPrice: freezed == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double?,completionDate: freezed == completionDate ? _self.completionDate : completionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,serviceType: freezed == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as ServiceType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,craftsman: freezed == craftsman ? _self.craftsman : craftsman // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderModel].
extension OrderModelPatterns on OrderModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'craftsman_id')  String craftsmanId,  String? title,  String description, @JsonKey(name: 'customer_notes')  String? customerNotes, @JsonKey(name: 'craftsman_notes')  String? craftsmanNotes, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(name: 'quoted_price')  double? quotedPrice, @JsonKey(name: 'final_price')  double? finalPrice, @JsonKey(name: 'completion_date')  DateTime? completionDate, @JsonKey(unknownEnumValue: OrderStatus.pending)  OrderStatus status, @JsonKey(name: 'service_type')  ServiceType? serviceType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'customer', includeToJson: false)  Map<String, dynamic>? customer, @JsonKey(name: 'craftsman', includeToJson: false)  Map<String, dynamic>? craftsman)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.id,_that.customerId,_that.craftsmanId,_that.title,_that.description,_that.customerNotes,_that.craftsmanNotes,_that.scheduledDate,_that.quotedPrice,_that.finalPrice,_that.completionDate,_that.status,_that.serviceType,_that.createdAt,_that.updatedAt,_that.customer,_that.craftsman);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'craftsman_id')  String craftsmanId,  String? title,  String description, @JsonKey(name: 'customer_notes')  String? customerNotes, @JsonKey(name: 'craftsman_notes')  String? craftsmanNotes, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(name: 'quoted_price')  double? quotedPrice, @JsonKey(name: 'final_price')  double? finalPrice, @JsonKey(name: 'completion_date')  DateTime? completionDate, @JsonKey(unknownEnumValue: OrderStatus.pending)  OrderStatus status, @JsonKey(name: 'service_type')  ServiceType? serviceType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'customer', includeToJson: false)  Map<String, dynamic>? customer, @JsonKey(name: 'craftsman', includeToJson: false)  Map<String, dynamic>? craftsman)  $default,) {final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that.id,_that.customerId,_that.craftsmanId,_that.title,_that.description,_that.customerNotes,_that.craftsmanNotes,_that.scheduledDate,_that.quotedPrice,_that.finalPrice,_that.completionDate,_that.status,_that.serviceType,_that.createdAt,_that.updatedAt,_that.customer,_that.craftsman);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'craftsman_id')  String craftsmanId,  String? title,  String description, @JsonKey(name: 'customer_notes')  String? customerNotes, @JsonKey(name: 'craftsman_notes')  String? craftsmanNotes, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(name: 'quoted_price')  double? quotedPrice, @JsonKey(name: 'final_price')  double? finalPrice, @JsonKey(name: 'completion_date')  DateTime? completionDate, @JsonKey(unknownEnumValue: OrderStatus.pending)  OrderStatus status, @JsonKey(name: 'service_type')  ServiceType? serviceType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'customer', includeToJson: false)  Map<String, dynamic>? customer, @JsonKey(name: 'craftsman', includeToJson: false)  Map<String, dynamic>? craftsman)?  $default,) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.id,_that.customerId,_that.craftsmanId,_that.title,_that.description,_that.customerNotes,_that.craftsmanNotes,_that.scheduledDate,_that.quotedPrice,_that.finalPrice,_that.completionDate,_that.status,_that.serviceType,_that.createdAt,_that.updatedAt,_that.customer,_that.craftsman);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderModel extends OrderModel {
  const _OrderModel({required this.id, @JsonKey(name: 'customer_id') required this.customerId, @JsonKey(name: 'craftsman_id') required this.craftsmanId, this.title, required this.description, @JsonKey(name: 'customer_notes') this.customerNotes, @JsonKey(name: 'craftsman_notes') this.craftsmanNotes, @JsonKey(name: 'scheduled_date') this.scheduledDate, @JsonKey(name: 'quoted_price') this.quotedPrice, @JsonKey(name: 'final_price') this.finalPrice, @JsonKey(name: 'completion_date') this.completionDate, @JsonKey(unknownEnumValue: OrderStatus.pending) required this.status, @JsonKey(name: 'service_type') this.serviceType, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'customer', includeToJson: false) final  Map<String, dynamic>? customer, @JsonKey(name: 'craftsman', includeToJson: false) final  Map<String, dynamic>? craftsman}): _customer = customer,_craftsman = craftsman,super._();
  factory _OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'customer_id') final  String customerId;
@override@JsonKey(name: 'craftsman_id') final  String craftsmanId;
@override final  String? title;
@override final  String description;
@override@JsonKey(name: 'customer_notes') final  String? customerNotes;
@override@JsonKey(name: 'craftsman_notes') final  String? craftsmanNotes;
@override@JsonKey(name: 'scheduled_date') final  DateTime? scheduledDate;
@override@JsonKey(name: 'quoted_price') final  double? quotedPrice;
@override@JsonKey(name: 'final_price') final  double? finalPrice;
@override@JsonKey(name: 'completion_date') final  DateTime? completionDate;
@override@JsonKey(unknownEnumValue: OrderStatus.pending) final  OrderStatus status;
@override@JsonKey(name: 'service_type') final  ServiceType? serviceType;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
// Add relation fields
 final  Map<String, dynamic>? _customer;
// Add relation fields
@override@JsonKey(name: 'customer', includeToJson: false) Map<String, dynamic>? get customer {
  final value = _customer;
  if (value == null) return null;
  if (_customer is EqualUnmodifiableMapView) return _customer;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _craftsman;
@override@JsonKey(name: 'craftsman', includeToJson: false) Map<String, dynamic>? get craftsman {
  final value = _craftsman;
  if (value == null) return null;
  if (_craftsman is EqualUnmodifiableMapView) return _craftsman;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderModelCopyWith<_OrderModel> get copyWith => __$OrderModelCopyWithImpl<_OrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.craftsmanId, craftsmanId) || other.craftsmanId == craftsmanId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.customerNotes, customerNotes) || other.customerNotes == customerNotes)&&(identical(other.craftsmanNotes, craftsmanNotes) || other.craftsmanNotes == craftsmanNotes)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.quotedPrice, quotedPrice) || other.quotedPrice == quotedPrice)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.completionDate, completionDate) || other.completionDate == completionDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._customer, _customer)&&const DeepCollectionEquality().equals(other._craftsman, _craftsman));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerId,craftsmanId,title,description,customerNotes,craftsmanNotes,scheduledDate,quotedPrice,finalPrice,completionDate,status,serviceType,createdAt,updatedAt,const DeepCollectionEquality().hash(_customer),const DeepCollectionEquality().hash(_craftsman));

@override
String toString() {
  return 'OrderModel(id: $id, customerId: $customerId, craftsmanId: $craftsmanId, title: $title, description: $description, customerNotes: $customerNotes, craftsmanNotes: $craftsmanNotes, scheduledDate: $scheduledDate, quotedPrice: $quotedPrice, finalPrice: $finalPrice, completionDate: $completionDate, status: $status, serviceType: $serviceType, createdAt: $createdAt, updatedAt: $updatedAt, customer: $customer, craftsman: $craftsman)';
}


}

/// @nodoc
abstract mixin class _$OrderModelCopyWith<$Res> implements $OrderModelCopyWith<$Res> {
  factory _$OrderModelCopyWith(_OrderModel value, $Res Function(_OrderModel) _then) = __$OrderModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'craftsman_id') String craftsmanId, String? title, String description,@JsonKey(name: 'customer_notes') String? customerNotes,@JsonKey(name: 'craftsman_notes') String? craftsmanNotes,@JsonKey(name: 'scheduled_date') DateTime? scheduledDate,@JsonKey(name: 'quoted_price') double? quotedPrice,@JsonKey(name: 'final_price') double? finalPrice,@JsonKey(name: 'completion_date') DateTime? completionDate,@JsonKey(unknownEnumValue: OrderStatus.pending) OrderStatus status,@JsonKey(name: 'service_type') ServiceType? serviceType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'customer', includeToJson: false) Map<String, dynamic>? customer,@JsonKey(name: 'craftsman', includeToJson: false) Map<String, dynamic>? craftsman
});




}
/// @nodoc
class __$OrderModelCopyWithImpl<$Res>
    implements _$OrderModelCopyWith<$Res> {
  __$OrderModelCopyWithImpl(this._self, this._then);

  final _OrderModel _self;
  final $Res Function(_OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? customerId = null,Object? craftsmanId = null,Object? title = freezed,Object? description = null,Object? customerNotes = freezed,Object? craftsmanNotes = freezed,Object? scheduledDate = freezed,Object? quotedPrice = freezed,Object? finalPrice = freezed,Object? completionDate = freezed,Object? status = null,Object? serviceType = freezed,Object? createdAt = null,Object? updatedAt = null,Object? customer = freezed,Object? craftsman = freezed,}) {
  return _then(_OrderModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,craftsmanId: null == craftsmanId ? _self.craftsmanId : craftsmanId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,customerNotes: freezed == customerNotes ? _self.customerNotes : customerNotes // ignore: cast_nullable_to_non_nullable
as String?,craftsmanNotes: freezed == craftsmanNotes ? _self.craftsmanNotes : craftsmanNotes // ignore: cast_nullable_to_non_nullable
as String?,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,quotedPrice: freezed == quotedPrice ? _self.quotedPrice : quotedPrice // ignore: cast_nullable_to_non_nullable
as double?,finalPrice: freezed == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double?,completionDate: freezed == completionDate ? _self.completionDate : completionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,serviceType: freezed == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as ServiceType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,customer: freezed == customer ? _self._customer : customer // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,craftsman: freezed == craftsman ? _self._craftsman : craftsman // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
