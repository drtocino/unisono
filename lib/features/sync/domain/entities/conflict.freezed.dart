// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conflict.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Conflict {

 String get id; String get entityType; String get entityId; String get fieldName; String get localValue; String get remoteValue; String get localHlc; String get remoteHlc; String get localUserId; String get remoteUserId; String? get resolution;// 'local', 'remote', 'manual'
 String? get resolvedValue; DateTime? get resolvedAt; DateTime get createdAt;
/// Create a copy of Conflict
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConflictCopyWith<Conflict> get copyWith => _$ConflictCopyWithImpl<Conflict>(this as Conflict, _$identity);

  /// Serializes this Conflict to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Conflict&&(identical(other.id, id) || other.id == id)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.fieldName, fieldName) || other.fieldName == fieldName)&&(identical(other.localValue, localValue) || other.localValue == localValue)&&(identical(other.remoteValue, remoteValue) || other.remoteValue == remoteValue)&&(identical(other.localHlc, localHlc) || other.localHlc == localHlc)&&(identical(other.remoteHlc, remoteHlc) || other.remoteHlc == remoteHlc)&&(identical(other.localUserId, localUserId) || other.localUserId == localUserId)&&(identical(other.remoteUserId, remoteUserId) || other.remoteUserId == remoteUserId)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.resolvedValue, resolvedValue) || other.resolvedValue == resolvedValue)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,entityType,entityId,fieldName,localValue,remoteValue,localHlc,remoteHlc,localUserId,remoteUserId,resolution,resolvedValue,resolvedAt,createdAt);

@override
String toString() {
  return 'Conflict(id: $id, entityType: $entityType, entityId: $entityId, fieldName: $fieldName, localValue: $localValue, remoteValue: $remoteValue, localHlc: $localHlc, remoteHlc: $remoteHlc, localUserId: $localUserId, remoteUserId: $remoteUserId, resolution: $resolution, resolvedValue: $resolvedValue, resolvedAt: $resolvedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ConflictCopyWith<$Res>  {
  factory $ConflictCopyWith(Conflict value, $Res Function(Conflict) _then) = _$ConflictCopyWithImpl;
@useResult
$Res call({
 String id, String entityType, String entityId, String fieldName, String localValue, String remoteValue, String localHlc, String remoteHlc, String localUserId, String remoteUserId, String? resolution, String? resolvedValue, DateTime? resolvedAt, DateTime createdAt
});




}
/// @nodoc
class _$ConflictCopyWithImpl<$Res>
    implements $ConflictCopyWith<$Res> {
  _$ConflictCopyWithImpl(this._self, this._then);

  final Conflict _self;
  final $Res Function(Conflict) _then;

/// Create a copy of Conflict
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? entityType = null,Object? entityId = null,Object? fieldName = null,Object? localValue = null,Object? remoteValue = null,Object? localHlc = null,Object? remoteHlc = null,Object? localUserId = null,Object? remoteUserId = null,Object? resolution = freezed,Object? resolvedValue = freezed,Object? resolvedAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,fieldName: null == fieldName ? _self.fieldName : fieldName // ignore: cast_nullable_to_non_nullable
as String,localValue: null == localValue ? _self.localValue : localValue // ignore: cast_nullable_to_non_nullable
as String,remoteValue: null == remoteValue ? _self.remoteValue : remoteValue // ignore: cast_nullable_to_non_nullable
as String,localHlc: null == localHlc ? _self.localHlc : localHlc // ignore: cast_nullable_to_non_nullable
as String,remoteHlc: null == remoteHlc ? _self.remoteHlc : remoteHlc // ignore: cast_nullable_to_non_nullable
as String,localUserId: null == localUserId ? _self.localUserId : localUserId // ignore: cast_nullable_to_non_nullable
as String,remoteUserId: null == remoteUserId ? _self.remoteUserId : remoteUserId // ignore: cast_nullable_to_non_nullable
as String,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,resolvedValue: freezed == resolvedValue ? _self.resolvedValue : resolvedValue // ignore: cast_nullable_to_non_nullable
as String?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Conflict].
extension ConflictPatterns on Conflict {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Conflict value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Conflict() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Conflict value)  $default,){
final _that = this;
switch (_that) {
case _Conflict():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Conflict value)?  $default,){
final _that = this;
switch (_that) {
case _Conflict() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String entityType,  String entityId,  String fieldName,  String localValue,  String remoteValue,  String localHlc,  String remoteHlc,  String localUserId,  String remoteUserId,  String? resolution,  String? resolvedValue,  DateTime? resolvedAt,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Conflict() when $default != null:
return $default(_that.id,_that.entityType,_that.entityId,_that.fieldName,_that.localValue,_that.remoteValue,_that.localHlc,_that.remoteHlc,_that.localUserId,_that.remoteUserId,_that.resolution,_that.resolvedValue,_that.resolvedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String entityType,  String entityId,  String fieldName,  String localValue,  String remoteValue,  String localHlc,  String remoteHlc,  String localUserId,  String remoteUserId,  String? resolution,  String? resolvedValue,  DateTime? resolvedAt,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Conflict():
return $default(_that.id,_that.entityType,_that.entityId,_that.fieldName,_that.localValue,_that.remoteValue,_that.localHlc,_that.remoteHlc,_that.localUserId,_that.remoteUserId,_that.resolution,_that.resolvedValue,_that.resolvedAt,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String entityType,  String entityId,  String fieldName,  String localValue,  String remoteValue,  String localHlc,  String remoteHlc,  String localUserId,  String remoteUserId,  String? resolution,  String? resolvedValue,  DateTime? resolvedAt,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Conflict() when $default != null:
return $default(_that.id,_that.entityType,_that.entityId,_that.fieldName,_that.localValue,_that.remoteValue,_that.localHlc,_that.remoteHlc,_that.localUserId,_that.remoteUserId,_that.resolution,_that.resolvedValue,_that.resolvedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Conflict implements Conflict {
  const _Conflict({required this.id, required this.entityType, required this.entityId, required this.fieldName, required this.localValue, required this.remoteValue, required this.localHlc, required this.remoteHlc, required this.localUserId, required this.remoteUserId, this.resolution, this.resolvedValue, this.resolvedAt, required this.createdAt});
  factory _Conflict.fromJson(Map<String, dynamic> json) => _$ConflictFromJson(json);

@override final  String id;
@override final  String entityType;
@override final  String entityId;
@override final  String fieldName;
@override final  String localValue;
@override final  String remoteValue;
@override final  String localHlc;
@override final  String remoteHlc;
@override final  String localUserId;
@override final  String remoteUserId;
@override final  String? resolution;
// 'local', 'remote', 'manual'
@override final  String? resolvedValue;
@override final  DateTime? resolvedAt;
@override final  DateTime createdAt;

/// Create a copy of Conflict
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConflictCopyWith<_Conflict> get copyWith => __$ConflictCopyWithImpl<_Conflict>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConflictToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Conflict&&(identical(other.id, id) || other.id == id)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.fieldName, fieldName) || other.fieldName == fieldName)&&(identical(other.localValue, localValue) || other.localValue == localValue)&&(identical(other.remoteValue, remoteValue) || other.remoteValue == remoteValue)&&(identical(other.localHlc, localHlc) || other.localHlc == localHlc)&&(identical(other.remoteHlc, remoteHlc) || other.remoteHlc == remoteHlc)&&(identical(other.localUserId, localUserId) || other.localUserId == localUserId)&&(identical(other.remoteUserId, remoteUserId) || other.remoteUserId == remoteUserId)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.resolvedValue, resolvedValue) || other.resolvedValue == resolvedValue)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,entityType,entityId,fieldName,localValue,remoteValue,localHlc,remoteHlc,localUserId,remoteUserId,resolution,resolvedValue,resolvedAt,createdAt);

@override
String toString() {
  return 'Conflict(id: $id, entityType: $entityType, entityId: $entityId, fieldName: $fieldName, localValue: $localValue, remoteValue: $remoteValue, localHlc: $localHlc, remoteHlc: $remoteHlc, localUserId: $localUserId, remoteUserId: $remoteUserId, resolution: $resolution, resolvedValue: $resolvedValue, resolvedAt: $resolvedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ConflictCopyWith<$Res> implements $ConflictCopyWith<$Res> {
  factory _$ConflictCopyWith(_Conflict value, $Res Function(_Conflict) _then) = __$ConflictCopyWithImpl;
@override @useResult
$Res call({
 String id, String entityType, String entityId, String fieldName, String localValue, String remoteValue, String localHlc, String remoteHlc, String localUserId, String remoteUserId, String? resolution, String? resolvedValue, DateTime? resolvedAt, DateTime createdAt
});




}
/// @nodoc
class __$ConflictCopyWithImpl<$Res>
    implements _$ConflictCopyWith<$Res> {
  __$ConflictCopyWithImpl(this._self, this._then);

  final _Conflict _self;
  final $Res Function(_Conflict) _then;

/// Create a copy of Conflict
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? entityType = null,Object? entityId = null,Object? fieldName = null,Object? localValue = null,Object? remoteValue = null,Object? localHlc = null,Object? remoteHlc = null,Object? localUserId = null,Object? remoteUserId = null,Object? resolution = freezed,Object? resolvedValue = freezed,Object? resolvedAt = freezed,Object? createdAt = null,}) {
  return _then(_Conflict(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,fieldName: null == fieldName ? _self.fieldName : fieldName // ignore: cast_nullable_to_non_nullable
as String,localValue: null == localValue ? _self.localValue : localValue // ignore: cast_nullable_to_non_nullable
as String,remoteValue: null == remoteValue ? _self.remoteValue : remoteValue // ignore: cast_nullable_to_non_nullable
as String,localHlc: null == localHlc ? _self.localHlc : localHlc // ignore: cast_nullable_to_non_nullable
as String,remoteHlc: null == remoteHlc ? _self.remoteHlc : remoteHlc // ignore: cast_nullable_to_non_nullable
as String,localUserId: null == localUserId ? _self.localUserId : localUserId // ignore: cast_nullable_to_non_nullable
as String,remoteUserId: null == remoteUserId ? _self.remoteUserId : remoteUserId // ignore: cast_nullable_to_non_nullable
as String,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,resolvedValue: freezed == resolvedValue ? _self.resolvedValue : resolvedValue // ignore: cast_nullable_to_non_nullable
as String?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
