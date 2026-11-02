// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'craftsman_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CraftsmanOrderState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CraftsmanOrderState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CraftsmanOrderState()';
}


}

/// @nodoc
class $CraftsmanOrderStateCopyWith<$Res>  {
$CraftsmanOrderStateCopyWith(CraftsmanOrderState _, $Res Function(CraftsmanOrderState) __);
}


/// Adds pattern-matching-related methods to [CraftsmanOrderState].
extension CraftsmanOrderStatePatterns on CraftsmanOrderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CraftsmanOrderLoading value)?  loading,TResult Function( _CraftsmanOrderLoaded value)?  loaded,TResult Function( _CraftsmanOrderError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CraftsmanOrderLoading() when loading != null:
return loading(_that);case _CraftsmanOrderLoaded() when loaded != null:
return loaded(_that);case _CraftsmanOrderError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CraftsmanOrderLoading value)  loading,required TResult Function( _CraftsmanOrderLoaded value)  loaded,required TResult Function( _CraftsmanOrderError value)  error,}){
final _that = this;
switch (_that) {
case _CraftsmanOrderLoading():
return loading(_that);case _CraftsmanOrderLoaded():
return loaded(_that);case _CraftsmanOrderError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CraftsmanOrderLoading value)?  loading,TResult? Function( _CraftsmanOrderLoaded value)?  loaded,TResult? Function( _CraftsmanOrderError value)?  error,}){
final _that = this;
switch (_that) {
case _CraftsmanOrderLoading() when loading != null:
return loading(_that);case _CraftsmanOrderLoaded() when loaded != null:
return loaded(_that);case _CraftsmanOrderError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<OrderEntity> orders,  String craftsmanName,  CraftsmanOrderFilter filter,  bool isUpdating)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CraftsmanOrderLoading() when loading != null:
return loading();case _CraftsmanOrderLoaded() when loaded != null:
return loaded(_that.orders,_that.craftsmanName,_that.filter,_that.isUpdating);case _CraftsmanOrderError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<OrderEntity> orders,  String craftsmanName,  CraftsmanOrderFilter filter,  bool isUpdating)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _CraftsmanOrderLoading():
return loading();case _CraftsmanOrderLoaded():
return loaded(_that.orders,_that.craftsmanName,_that.filter,_that.isUpdating);case _CraftsmanOrderError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<OrderEntity> orders,  String craftsmanName,  CraftsmanOrderFilter filter,  bool isUpdating)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _CraftsmanOrderLoading() when loading != null:
return loading();case _CraftsmanOrderLoaded() when loaded != null:
return loaded(_that.orders,_that.craftsmanName,_that.filter,_that.isUpdating);case _CraftsmanOrderError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _CraftsmanOrderLoading implements CraftsmanOrderState {
  const _CraftsmanOrderLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CraftsmanOrderLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CraftsmanOrderState.loading()';
}


}




/// @nodoc


class _CraftsmanOrderLoaded implements CraftsmanOrderState {
  const _CraftsmanOrderLoaded({required final  List<OrderEntity> orders, required this.craftsmanName, this.filter = CraftsmanOrderFilter.all, this.isUpdating = false}): _orders = orders;
  

 final  List<OrderEntity> _orders;
 List<OrderEntity> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

 final  String craftsmanName;
@JsonKey() final  CraftsmanOrderFilter filter;
@JsonKey() final  bool isUpdating;

/// Create a copy of CraftsmanOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CraftsmanOrderLoadedCopyWith<_CraftsmanOrderLoaded> get copyWith => __$CraftsmanOrderLoadedCopyWithImpl<_CraftsmanOrderLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CraftsmanOrderLoaded&&const DeepCollectionEquality().equals(other._orders, _orders)&&(identical(other.craftsmanName, craftsmanName) || other.craftsmanName == craftsmanName)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.isUpdating, isUpdating) || other.isUpdating == isUpdating));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders),craftsmanName,filter,isUpdating);

@override
String toString() {
  return 'CraftsmanOrderState.loaded(orders: $orders, craftsmanName: $craftsmanName, filter: $filter, isUpdating: $isUpdating)';
}


}

/// @nodoc
abstract mixin class _$CraftsmanOrderLoadedCopyWith<$Res> implements $CraftsmanOrderStateCopyWith<$Res> {
  factory _$CraftsmanOrderLoadedCopyWith(_CraftsmanOrderLoaded value, $Res Function(_CraftsmanOrderLoaded) _then) = __$CraftsmanOrderLoadedCopyWithImpl;
@useResult
$Res call({
 List<OrderEntity> orders, String craftsmanName, CraftsmanOrderFilter filter, bool isUpdating
});




}
/// @nodoc
class __$CraftsmanOrderLoadedCopyWithImpl<$Res>
    implements _$CraftsmanOrderLoadedCopyWith<$Res> {
  __$CraftsmanOrderLoadedCopyWithImpl(this._self, this._then);

  final _CraftsmanOrderLoaded _self;
  final $Res Function(_CraftsmanOrderLoaded) _then;

/// Create a copy of CraftsmanOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orders = null,Object? craftsmanName = null,Object? filter = null,Object? isUpdating = null,}) {
  return _then(_CraftsmanOrderLoaded(
orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<OrderEntity>,craftsmanName: null == craftsmanName ? _self.craftsmanName : craftsmanName // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CraftsmanOrderFilter,isUpdating: null == isUpdating ? _self.isUpdating : isUpdating // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _CraftsmanOrderError implements CraftsmanOrderState {
  const _CraftsmanOrderError({required this.message});
  

 final  String message;

/// Create a copy of CraftsmanOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CraftsmanOrderErrorCopyWith<_CraftsmanOrderError> get copyWith => __$CraftsmanOrderErrorCopyWithImpl<_CraftsmanOrderError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CraftsmanOrderError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CraftsmanOrderState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CraftsmanOrderErrorCopyWith<$Res> implements $CraftsmanOrderStateCopyWith<$Res> {
  factory _$CraftsmanOrderErrorCopyWith(_CraftsmanOrderError value, $Res Function(_CraftsmanOrderError) _then) = __$CraftsmanOrderErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CraftsmanOrderErrorCopyWithImpl<$Res>
    implements _$CraftsmanOrderErrorCopyWith<$Res> {
  __$CraftsmanOrderErrorCopyWithImpl(this._self, this._then);

  final _CraftsmanOrderError _self;
  final $Res Function(_CraftsmanOrderError) _then;

/// Create a copy of CraftsmanOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CraftsmanOrderError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
