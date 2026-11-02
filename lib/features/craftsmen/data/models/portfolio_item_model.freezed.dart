// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'portfolio_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PortfolioItemModel {

 String get id;@JsonKey(name: 'craftsman_id') String get craftsmanId; String? get title;@JsonKey(name: 'image_url') String get imageUrl; String? get description;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of PortfolioItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortfolioItemModelCopyWith<PortfolioItemModel> get copyWith => _$PortfolioItemModelCopyWithImpl<PortfolioItemModel>(this as PortfolioItemModel, _$identity);

  /// Serializes this PortfolioItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.craftsmanId, craftsmanId) || other.craftsmanId == craftsmanId)&&(identical(other.title, title) || other.title == title)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,craftsmanId,title,imageUrl,description,createdAt);

@override
String toString() {
  return 'PortfolioItemModel(id: $id, craftsmanId: $craftsmanId, title: $title, imageUrl: $imageUrl, description: $description, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PortfolioItemModelCopyWith<$Res>  {
  factory $PortfolioItemModelCopyWith(PortfolioItemModel value, $Res Function(PortfolioItemModel) _then) = _$PortfolioItemModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'craftsman_id') String craftsmanId, String? title,@JsonKey(name: 'image_url') String imageUrl, String? description,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$PortfolioItemModelCopyWithImpl<$Res>
    implements $PortfolioItemModelCopyWith<$Res> {
  _$PortfolioItemModelCopyWithImpl(this._self, this._then);

  final PortfolioItemModel _self;
  final $Res Function(PortfolioItemModel) _then;

/// Create a copy of PortfolioItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? craftsmanId = null,Object? title = freezed,Object? imageUrl = null,Object? description = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,craftsmanId: null == craftsmanId ? _self.craftsmanId : craftsmanId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PortfolioItemModel].
extension PortfolioItemModelPatterns on PortfolioItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortfolioItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortfolioItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortfolioItemModel value)  $default,){
final _that = this;
switch (_that) {
case _PortfolioItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortfolioItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _PortfolioItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'craftsman_id')  String craftsmanId,  String? title, @JsonKey(name: 'image_url')  String imageUrl,  String? description, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortfolioItemModel() when $default != null:
return $default(_that.id,_that.craftsmanId,_that.title,_that.imageUrl,_that.description,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'craftsman_id')  String craftsmanId,  String? title, @JsonKey(name: 'image_url')  String imageUrl,  String? description, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PortfolioItemModel():
return $default(_that.id,_that.craftsmanId,_that.title,_that.imageUrl,_that.description,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'craftsman_id')  String craftsmanId,  String? title, @JsonKey(name: 'image_url')  String imageUrl,  String? description, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PortfolioItemModel() when $default != null:
return $default(_that.id,_that.craftsmanId,_that.title,_that.imageUrl,_that.description,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortfolioItemModel extends PortfolioItemModel {
  const _PortfolioItemModel({required this.id, @JsonKey(name: 'craftsman_id') required this.craftsmanId, this.title, @JsonKey(name: 'image_url') required this.imageUrl, this.description, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _PortfolioItemModel.fromJson(Map<String, dynamic> json) => _$PortfolioItemModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'craftsman_id') final  String craftsmanId;
@override final  String? title;
@override@JsonKey(name: 'image_url') final  String imageUrl;
@override final  String? description;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of PortfolioItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortfolioItemModelCopyWith<_PortfolioItemModel> get copyWith => __$PortfolioItemModelCopyWithImpl<_PortfolioItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortfolioItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortfolioItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.craftsmanId, craftsmanId) || other.craftsmanId == craftsmanId)&&(identical(other.title, title) || other.title == title)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,craftsmanId,title,imageUrl,description,createdAt);

@override
String toString() {
  return 'PortfolioItemModel(id: $id, craftsmanId: $craftsmanId, title: $title, imageUrl: $imageUrl, description: $description, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PortfolioItemModelCopyWith<$Res> implements $PortfolioItemModelCopyWith<$Res> {
  factory _$PortfolioItemModelCopyWith(_PortfolioItemModel value, $Res Function(_PortfolioItemModel) _then) = __$PortfolioItemModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'craftsman_id') String craftsmanId, String? title,@JsonKey(name: 'image_url') String imageUrl, String? description,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$PortfolioItemModelCopyWithImpl<$Res>
    implements _$PortfolioItemModelCopyWith<$Res> {
  __$PortfolioItemModelCopyWithImpl(this._self, this._then);

  final _PortfolioItemModel _self;
  final $Res Function(_PortfolioItemModel) _then;

/// Create a copy of PortfolioItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? craftsmanId = null,Object? title = freezed,Object? imageUrl = null,Object? description = freezed,Object? createdAt = null,}) {
  return _then(_PortfolioItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,craftsmanId: null == craftsmanId ? _self.craftsmanId : craftsmanId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
