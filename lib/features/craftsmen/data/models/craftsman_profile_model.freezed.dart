// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'craftsman_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CraftsmanProfileModel {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'craft_id') int? get craftId; String? get bio;@JsonKey(name: 'price_starts') num? get priceStarts;@JsonKey(name: 'years_exp') int? get yearsExp;@JsonKey(name: 'is_available') bool get isAvailable;@JsonKey(name: 'avg_rating') num get avgRating;@JsonKey(name: 'total_reviews') int get totalReviews;@JsonKey(name: 'verification_status', unknownEnumValue: VerificationStatus.unverified) VerificationStatus get verificationStatus;@JsonKey(name: 'created_at') DateTime get createdAt;// Joined profile data
@JsonKey(name: 'profiles', includeToJson: false) Map<String, dynamic>? get profileData;@JsonKey(name: 'crafts', includeToJson: false) Map<String, dynamic>? get craftData;
/// Create a copy of CraftsmanProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CraftsmanProfileModelCopyWith<CraftsmanProfileModel> get copyWith => _$CraftsmanProfileModelCopyWithImpl<CraftsmanProfileModel>(this as CraftsmanProfileModel, _$identity);

  /// Serializes this CraftsmanProfileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CraftsmanProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.craftId, craftId) || other.craftId == craftId)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.priceStarts, priceStarts) || other.priceStarts == priceStarts)&&(identical(other.yearsExp, yearsExp) || other.yearsExp == yearsExp)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.avgRating, avgRating) || other.avgRating == avgRating)&&(identical(other.totalReviews, totalReviews) || other.totalReviews == totalReviews)&&(identical(other.verificationStatus, verificationStatus) || other.verificationStatus == verificationStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.profileData, profileData)&&const DeepCollectionEquality().equals(other.craftData, craftData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,craftId,bio,priceStarts,yearsExp,isAvailable,avgRating,totalReviews,verificationStatus,createdAt,const DeepCollectionEquality().hash(profileData),const DeepCollectionEquality().hash(craftData));

@override
String toString() {
  return 'CraftsmanProfileModel(id: $id, userId: $userId, craftId: $craftId, bio: $bio, priceStarts: $priceStarts, yearsExp: $yearsExp, isAvailable: $isAvailable, avgRating: $avgRating, totalReviews: $totalReviews, verificationStatus: $verificationStatus, createdAt: $createdAt, profileData: $profileData, craftData: $craftData)';
}


}

/// @nodoc
abstract mixin class $CraftsmanProfileModelCopyWith<$Res>  {
  factory $CraftsmanProfileModelCopyWith(CraftsmanProfileModel value, $Res Function(CraftsmanProfileModel) _then) = _$CraftsmanProfileModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'craft_id') int? craftId, String? bio,@JsonKey(name: 'price_starts') num? priceStarts,@JsonKey(name: 'years_exp') int? yearsExp,@JsonKey(name: 'is_available') bool isAvailable,@JsonKey(name: 'avg_rating') num avgRating,@JsonKey(name: 'total_reviews') int totalReviews,@JsonKey(name: 'verification_status', unknownEnumValue: VerificationStatus.unverified) VerificationStatus verificationStatus,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'profiles', includeToJson: false) Map<String, dynamic>? profileData,@JsonKey(name: 'crafts', includeToJson: false) Map<String, dynamic>? craftData
});




}
/// @nodoc
class _$CraftsmanProfileModelCopyWithImpl<$Res>
    implements $CraftsmanProfileModelCopyWith<$Res> {
  _$CraftsmanProfileModelCopyWithImpl(this._self, this._then);

  final CraftsmanProfileModel _self;
  final $Res Function(CraftsmanProfileModel) _then;

/// Create a copy of CraftsmanProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? craftId = freezed,Object? bio = freezed,Object? priceStarts = freezed,Object? yearsExp = freezed,Object? isAvailable = null,Object? avgRating = null,Object? totalReviews = null,Object? verificationStatus = null,Object? createdAt = null,Object? profileData = freezed,Object? craftData = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,craftId: freezed == craftId ? _self.craftId : craftId // ignore: cast_nullable_to_non_nullable
as int?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,priceStarts: freezed == priceStarts ? _self.priceStarts : priceStarts // ignore: cast_nullable_to_non_nullable
as num?,yearsExp: freezed == yearsExp ? _self.yearsExp : yearsExp // ignore: cast_nullable_to_non_nullable
as int?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,avgRating: null == avgRating ? _self.avgRating : avgRating // ignore: cast_nullable_to_non_nullable
as num,totalReviews: null == totalReviews ? _self.totalReviews : totalReviews // ignore: cast_nullable_to_non_nullable
as int,verificationStatus: null == verificationStatus ? _self.verificationStatus : verificationStatus // ignore: cast_nullable_to_non_nullable
as VerificationStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,profileData: freezed == profileData ? _self.profileData : profileData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,craftData: freezed == craftData ? _self.craftData : craftData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CraftsmanProfileModel].
extension CraftsmanProfileModelPatterns on CraftsmanProfileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CraftsmanProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CraftsmanProfileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CraftsmanProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _CraftsmanProfileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CraftsmanProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _CraftsmanProfileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'craft_id')  int? craftId,  String? bio, @JsonKey(name: 'price_starts')  num? priceStarts, @JsonKey(name: 'years_exp')  int? yearsExp, @JsonKey(name: 'is_available')  bool isAvailable, @JsonKey(name: 'avg_rating')  num avgRating, @JsonKey(name: 'total_reviews')  int totalReviews, @JsonKey(name: 'verification_status', unknownEnumValue: VerificationStatus.unverified)  VerificationStatus verificationStatus, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'profiles', includeToJson: false)  Map<String, dynamic>? profileData, @JsonKey(name: 'crafts', includeToJson: false)  Map<String, dynamic>? craftData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CraftsmanProfileModel() when $default != null:
return $default(_that.id,_that.userId,_that.craftId,_that.bio,_that.priceStarts,_that.yearsExp,_that.isAvailable,_that.avgRating,_that.totalReviews,_that.verificationStatus,_that.createdAt,_that.profileData,_that.craftData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'craft_id')  int? craftId,  String? bio, @JsonKey(name: 'price_starts')  num? priceStarts, @JsonKey(name: 'years_exp')  int? yearsExp, @JsonKey(name: 'is_available')  bool isAvailable, @JsonKey(name: 'avg_rating')  num avgRating, @JsonKey(name: 'total_reviews')  int totalReviews, @JsonKey(name: 'verification_status', unknownEnumValue: VerificationStatus.unverified)  VerificationStatus verificationStatus, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'profiles', includeToJson: false)  Map<String, dynamic>? profileData, @JsonKey(name: 'crafts', includeToJson: false)  Map<String, dynamic>? craftData)  $default,) {final _that = this;
switch (_that) {
case _CraftsmanProfileModel():
return $default(_that.id,_that.userId,_that.craftId,_that.bio,_that.priceStarts,_that.yearsExp,_that.isAvailable,_that.avgRating,_that.totalReviews,_that.verificationStatus,_that.createdAt,_that.profileData,_that.craftData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'craft_id')  int? craftId,  String? bio, @JsonKey(name: 'price_starts')  num? priceStarts, @JsonKey(name: 'years_exp')  int? yearsExp, @JsonKey(name: 'is_available')  bool isAvailable, @JsonKey(name: 'avg_rating')  num avgRating, @JsonKey(name: 'total_reviews')  int totalReviews, @JsonKey(name: 'verification_status', unknownEnumValue: VerificationStatus.unverified)  VerificationStatus verificationStatus, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'profiles', includeToJson: false)  Map<String, dynamic>? profileData, @JsonKey(name: 'crafts', includeToJson: false)  Map<String, dynamic>? craftData)?  $default,) {final _that = this;
switch (_that) {
case _CraftsmanProfileModel() when $default != null:
return $default(_that.id,_that.userId,_that.craftId,_that.bio,_that.priceStarts,_that.yearsExp,_that.isAvailable,_that.avgRating,_that.totalReviews,_that.verificationStatus,_that.createdAt,_that.profileData,_that.craftData);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CraftsmanProfileModel extends CraftsmanProfileModel {
  const _CraftsmanProfileModel({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'craft_id') this.craftId, this.bio, @JsonKey(name: 'price_starts') this.priceStarts, @JsonKey(name: 'years_exp') this.yearsExp, @JsonKey(name: 'is_available') this.isAvailable = true, @JsonKey(name: 'avg_rating') this.avgRating = 0.0, @JsonKey(name: 'total_reviews') this.totalReviews = 0, @JsonKey(name: 'verification_status', unknownEnumValue: VerificationStatus.unverified) this.verificationStatus = VerificationStatus.unverified, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'profiles', includeToJson: false) final  Map<String, dynamic>? profileData, @JsonKey(name: 'crafts', includeToJson: false) final  Map<String, dynamic>? craftData}): _profileData = profileData,_craftData = craftData,super._();
  factory _CraftsmanProfileModel.fromJson(Map<String, dynamic> json) => _$CraftsmanProfileModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'craft_id') final  int? craftId;
@override final  String? bio;
@override@JsonKey(name: 'price_starts') final  num? priceStarts;
@override@JsonKey(name: 'years_exp') final  int? yearsExp;
@override@JsonKey(name: 'is_available') final  bool isAvailable;
@override@JsonKey(name: 'avg_rating') final  num avgRating;
@override@JsonKey(name: 'total_reviews') final  int totalReviews;
@override@JsonKey(name: 'verification_status', unknownEnumValue: VerificationStatus.unverified) final  VerificationStatus verificationStatus;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
// Joined profile data
 final  Map<String, dynamic>? _profileData;
// Joined profile data
@override@JsonKey(name: 'profiles', includeToJson: false) Map<String, dynamic>? get profileData {
  final value = _profileData;
  if (value == null) return null;
  if (_profileData is EqualUnmodifiableMapView) return _profileData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _craftData;
@override@JsonKey(name: 'crafts', includeToJson: false) Map<String, dynamic>? get craftData {
  final value = _craftData;
  if (value == null) return null;
  if (_craftData is EqualUnmodifiableMapView) return _craftData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of CraftsmanProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CraftsmanProfileModelCopyWith<_CraftsmanProfileModel> get copyWith => __$CraftsmanProfileModelCopyWithImpl<_CraftsmanProfileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CraftsmanProfileModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CraftsmanProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.craftId, craftId) || other.craftId == craftId)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.priceStarts, priceStarts) || other.priceStarts == priceStarts)&&(identical(other.yearsExp, yearsExp) || other.yearsExp == yearsExp)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.avgRating, avgRating) || other.avgRating == avgRating)&&(identical(other.totalReviews, totalReviews) || other.totalReviews == totalReviews)&&(identical(other.verificationStatus, verificationStatus) || other.verificationStatus == verificationStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._profileData, _profileData)&&const DeepCollectionEquality().equals(other._craftData, _craftData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,craftId,bio,priceStarts,yearsExp,isAvailable,avgRating,totalReviews,verificationStatus,createdAt,const DeepCollectionEquality().hash(_profileData),const DeepCollectionEquality().hash(_craftData));

@override
String toString() {
  return 'CraftsmanProfileModel(id: $id, userId: $userId, craftId: $craftId, bio: $bio, priceStarts: $priceStarts, yearsExp: $yearsExp, isAvailable: $isAvailable, avgRating: $avgRating, totalReviews: $totalReviews, verificationStatus: $verificationStatus, createdAt: $createdAt, profileData: $profileData, craftData: $craftData)';
}


}

/// @nodoc
abstract mixin class _$CraftsmanProfileModelCopyWith<$Res> implements $CraftsmanProfileModelCopyWith<$Res> {
  factory _$CraftsmanProfileModelCopyWith(_CraftsmanProfileModel value, $Res Function(_CraftsmanProfileModel) _then) = __$CraftsmanProfileModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'craft_id') int? craftId, String? bio,@JsonKey(name: 'price_starts') num? priceStarts,@JsonKey(name: 'years_exp') int? yearsExp,@JsonKey(name: 'is_available') bool isAvailable,@JsonKey(name: 'avg_rating') num avgRating,@JsonKey(name: 'total_reviews') int totalReviews,@JsonKey(name: 'verification_status', unknownEnumValue: VerificationStatus.unverified) VerificationStatus verificationStatus,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'profiles', includeToJson: false) Map<String, dynamic>? profileData,@JsonKey(name: 'crafts', includeToJson: false) Map<String, dynamic>? craftData
});




}
/// @nodoc
class __$CraftsmanProfileModelCopyWithImpl<$Res>
    implements _$CraftsmanProfileModelCopyWith<$Res> {
  __$CraftsmanProfileModelCopyWithImpl(this._self, this._then);

  final _CraftsmanProfileModel _self;
  final $Res Function(_CraftsmanProfileModel) _then;

/// Create a copy of CraftsmanProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? craftId = freezed,Object? bio = freezed,Object? priceStarts = freezed,Object? yearsExp = freezed,Object? isAvailable = null,Object? avgRating = null,Object? totalReviews = null,Object? verificationStatus = null,Object? createdAt = null,Object? profileData = freezed,Object? craftData = freezed,}) {
  return _then(_CraftsmanProfileModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,craftId: freezed == craftId ? _self.craftId : craftId // ignore: cast_nullable_to_non_nullable
as int?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,priceStarts: freezed == priceStarts ? _self.priceStarts : priceStarts // ignore: cast_nullable_to_non_nullable
as num?,yearsExp: freezed == yearsExp ? _self.yearsExp : yearsExp // ignore: cast_nullable_to_non_nullable
as int?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,avgRating: null == avgRating ? _self.avgRating : avgRating // ignore: cast_nullable_to_non_nullable
as num,totalReviews: null == totalReviews ? _self.totalReviews : totalReviews // ignore: cast_nullable_to_non_nullable
as int,verificationStatus: null == verificationStatus ? _self.verificationStatus : verificationStatus // ignore: cast_nullable_to_non_nullable
as VerificationStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,profileData: freezed == profileData ? _self._profileData : profileData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,craftData: freezed == craftData ? _self._craftData : craftData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
