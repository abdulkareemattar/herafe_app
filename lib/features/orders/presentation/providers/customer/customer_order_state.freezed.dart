// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerOrderState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerOrderState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerOrderState()';
}


}

/// @nodoc
class $CustomerOrderStateCopyWith<$Res>  {
$CustomerOrderStateCopyWith(CustomerOrderState _, $Res Function(CustomerOrderState) __);
}


/// Adds pattern-matching-related methods to [CustomerOrderState].
extension CustomerOrderStatePatterns on CustomerOrderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CustomerOrderLoading value)?  loading,TResult Function( _CustomerOrderLoaded value)?  loaded,TResult Function( _CustomerOrderError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerOrderLoading() when loading != null:
return loading(_that);case _CustomerOrderLoaded() when loaded != null:
return loaded(_that);case _CustomerOrderError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CustomerOrderLoading value)  loading,required TResult Function( _CustomerOrderLoaded value)  loaded,required TResult Function( _CustomerOrderError value)  error,}){
final _that = this;
switch (_that) {
case _CustomerOrderLoading():
return loading(_that);case _CustomerOrderLoaded():
return loaded(_that);case _CustomerOrderError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CustomerOrderLoading value)?  loading,TResult? Function( _CustomerOrderLoaded value)?  loaded,TResult? Function( _CustomerOrderError value)?  error,}){
final _that = this;
switch (_that) {
case _CustomerOrderLoading() when loading != null:
return loading(_that);case _CustomerOrderLoaded() when loaded != null:
return loaded(_that);case _CustomerOrderError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<OrderEntity> orders,  CustomerOrderFilter filter,  bool isUpdating)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerOrderLoading() when loading != null:
return loading();case _CustomerOrderLoaded() when loaded != null:
return loaded(_that.orders,_that.filter,_that.isUpdating);case _CustomerOrderError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<OrderEntity> orders,  CustomerOrderFilter filter,  bool isUpdating)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _CustomerOrderLoading():
return loading();case _CustomerOrderLoaded():
return loaded(_that.orders,_that.filter,_that.isUpdating);case _CustomerOrderError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<OrderEntity> orders,  CustomerOrderFilter filter,  bool isUpdating)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _CustomerOrderLoading() when loading != null:
return loading();case _CustomerOrderLoaded() when loaded != null:
return loaded(_that.orders,_that.filter,_that.isUpdating);case _CustomerOrderError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerOrderLoading implements CustomerOrderState {
  const _CustomerOrderLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerOrderLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerOrderState.loading()';
}


}




/// @nodoc


class _CustomerOrderLoaded implements CustomerOrderState {
  const _CustomerOrderLoaded({required final  List<OrderEntity> orders, this.filter = CustomerOrderFilter.all, this.isUpdating = false}): _orders = orders;
  

 final  List<OrderEntity> _orders;
 List<OrderEntity> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

@JsonKey() final  CustomerOrderFilter filter;
@JsonKey() final  bool isUpdating;

/// Create a copy of CustomerOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerOrderLoadedCopyWith<_CustomerOrderLoaded> get copyWith => __$CustomerOrderLoadedCopyWithImpl<_CustomerOrderLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerOrderLoaded&&const DeepCollectionEquality().equals(other._orders, _orders)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.isUpdating, isUpdating) || other.isUpdating == isUpdating));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders),filter,isUpdating);

@override
String toString() {
  return 'CustomerOrderState.loaded(orders: $orders, filter: $filter, isUpdating: $isUpdating)';
}


}

/// @nodoc
abstract mixin class _$CustomerOrderLoadedCopyWith<$Res> implements $CustomerOrderStateCopyWith<$Res> {
  factory _$CustomerOrderLoadedCopyWith(_CustomerOrderLoaded value, $Res Function(_CustomerOrderLoaded) _then) = __$CustomerOrderLoadedCopyWithImpl;
@useResult
$Res call({
 List<OrderEntity> orders, CustomerOrderFilter filter, bool isUpdating
});




}
/// @nodoc
class __$CustomerOrderLoadedCopyWithImpl<$Res>
    implements _$CustomerOrderLoadedCopyWith<$Res> {
  __$CustomerOrderLoadedCopyWithImpl(this._self, this._then);

  final _CustomerOrderLoaded _self;
  final $Res Function(_CustomerOrderLoaded) _then;

/// Create a copy of CustomerOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orders = null,Object? filter = null,Object? isUpdating = null,}) {
  return _then(_CustomerOrderLoaded(
orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<OrderEntity>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CustomerOrderFilter,isUpdating: null == isUpdating ? _self.isUpdating : isUpdating // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _CustomerOrderError implements CustomerOrderState {
  const _CustomerOrderError({required this.message});
  

 final  String message;

/// Create a copy of CustomerOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerOrderErrorCopyWith<_CustomerOrderError> get copyWith => __$CustomerOrderErrorCopyWithImpl<_CustomerOrderError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerOrderError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CustomerOrderState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CustomerOrderErrorCopyWith<$Res> implements $CustomerOrderStateCopyWith<$Res> {
  factory _$CustomerOrderErrorCopyWith(_CustomerOrderError value, $Res Function(_CustomerOrderError) _then) = __$CustomerOrderErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CustomerOrderErrorCopyWithImpl<$Res>
    implements _$CustomerOrderErrorCopyWith<$Res> {
  __$CustomerOrderErrorCopyWithImpl(this._self, this._then);

  final _CustomerOrderError _self;
  final $Res Function(_CustomerOrderError) _then;

/// Create a copy of CustomerOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CustomerOrderError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
