// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_checkpoint.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncCheckpoint {

 String get entityType; String get lastHlcTimestamp; DateTime get updatedAt;
/// Create a copy of SyncCheckpoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncCheckpointCopyWith<SyncCheckpoint> get copyWith => _$SyncCheckpointCopyWithImpl<SyncCheckpoint>(this as SyncCheckpoint, _$identity);

  /// Serializes this SyncCheckpoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncCheckpoint&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.lastHlcTimestamp, lastHlcTimestamp) || other.lastHlcTimestamp == lastHlcTimestamp)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,lastHlcTimestamp,updatedAt);

@override
String toString() {
  return 'SyncCheckpoint(entityType: $entityType, lastHlcTimestamp: $lastHlcTimestamp, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SyncCheckpointCopyWith<$Res>  {
  factory $SyncCheckpointCopyWith(SyncCheckpoint value, $Res Function(SyncCheckpoint) _then) = _$SyncCheckpointCopyWithImpl;
@useResult
$Res call({
 String entityType, String lastHlcTimestamp, DateTime updatedAt
});




}
/// @nodoc
class _$SyncCheckpointCopyWithImpl<$Res>
    implements $SyncCheckpointCopyWith<$Res> {
  _$SyncCheckpointCopyWithImpl(this._self, this._then);

  final SyncCheckpoint _self;
  final $Res Function(SyncCheckpoint) _then;

/// Create a copy of SyncCheckpoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entityType = null,Object? lastHlcTimestamp = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,lastHlcTimestamp: null == lastHlcTimestamp ? _self.lastHlcTimestamp : lastHlcTimestamp // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncCheckpoint].
extension SyncCheckpointPatterns on SyncCheckpoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncCheckpoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncCheckpoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncCheckpoint value)  $default,){
final _that = this;
switch (_that) {
case _SyncCheckpoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncCheckpoint value)?  $default,){
final _that = this;
switch (_that) {
case _SyncCheckpoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String entityType,  String lastHlcTimestamp,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncCheckpoint() when $default != null:
return $default(_that.entityType,_that.lastHlcTimestamp,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String entityType,  String lastHlcTimestamp,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SyncCheckpoint():
return $default(_that.entityType,_that.lastHlcTimestamp,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String entityType,  String lastHlcTimestamp,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SyncCheckpoint() when $default != null:
return $default(_that.entityType,_that.lastHlcTimestamp,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncCheckpoint implements SyncCheckpoint {
  const _SyncCheckpoint({required this.entityType, required this.lastHlcTimestamp, required this.updatedAt});
  factory _SyncCheckpoint.fromJson(Map<String, dynamic> json) => _$SyncCheckpointFromJson(json);

@override final  String entityType;
@override final  String lastHlcTimestamp;
@override final  DateTime updatedAt;

/// Create a copy of SyncCheckpoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncCheckpointCopyWith<_SyncCheckpoint> get copyWith => __$SyncCheckpointCopyWithImpl<_SyncCheckpoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncCheckpointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncCheckpoint&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.lastHlcTimestamp, lastHlcTimestamp) || other.lastHlcTimestamp == lastHlcTimestamp)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,lastHlcTimestamp,updatedAt);

@override
String toString() {
  return 'SyncCheckpoint(entityType: $entityType, lastHlcTimestamp: $lastHlcTimestamp, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SyncCheckpointCopyWith<$Res> implements $SyncCheckpointCopyWith<$Res> {
  factory _$SyncCheckpointCopyWith(_SyncCheckpoint value, $Res Function(_SyncCheckpoint) _then) = __$SyncCheckpointCopyWithImpl;
@override @useResult
$Res call({
 String entityType, String lastHlcTimestamp, DateTime updatedAt
});




}
/// @nodoc
class __$SyncCheckpointCopyWithImpl<$Res>
    implements _$SyncCheckpointCopyWith<$Res> {
  __$SyncCheckpointCopyWithImpl(this._self, this._then);

  final _SyncCheckpoint _self;
  final $Res Function(_SyncCheckpoint) _then;

/// Create a copy of SyncCheckpoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entityType = null,Object? lastHlcTimestamp = null,Object? updatedAt = null,}) {
  return _then(_SyncCheckpoint(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,lastHlcTimestamp: null == lastHlcTimestamp ? _self.lastHlcTimestamp : lastHlcTimestamp // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
