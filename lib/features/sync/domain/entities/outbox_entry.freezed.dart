// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outbox_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OutboxEntry {

 String get operationId; String get entityType; String get entityId; String? get fieldName; String? get oldValue; String? get newValue; String get operationType;// 'INSERT', 'UPDATE', 'DELETE'
 String get hlcTimestamp; String get userId; String get status;// 'pending', 'processing', 'completed', 'failed'
 int get retryCount; DateTime get createdAt;
/// Create a copy of OutboxEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxEntryCopyWith<OutboxEntry> get copyWith => _$OutboxEntryCopyWithImpl<OutboxEntry>(this as OutboxEntry, _$identity);

  /// Serializes this OutboxEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxEntry&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.fieldName, fieldName) || other.fieldName == fieldName)&&(identical(other.oldValue, oldValue) || other.oldValue == oldValue)&&(identical(other.newValue, newValue) || other.newValue == newValue)&&(identical(other.operationType, operationType) || other.operationType == operationType)&&(identical(other.hlcTimestamp, hlcTimestamp) || other.hlcTimestamp == hlcTimestamp)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.status, status) || other.status == status)&&(identical(other.retryCount, retryCount) || other.retryCount == retryCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,operationId,entityType,entityId,fieldName,oldValue,newValue,operationType,hlcTimestamp,userId,status,retryCount,createdAt);

@override
String toString() {
  return 'OutboxEntry(operationId: $operationId, entityType: $entityType, entityId: $entityId, fieldName: $fieldName, oldValue: $oldValue, newValue: $newValue, operationType: $operationType, hlcTimestamp: $hlcTimestamp, userId: $userId, status: $status, retryCount: $retryCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $OutboxEntryCopyWith<$Res>  {
  factory $OutboxEntryCopyWith(OutboxEntry value, $Res Function(OutboxEntry) _then) = _$OutboxEntryCopyWithImpl;
@useResult
$Res call({
 String operationId, String entityType, String entityId, String? fieldName, String? oldValue, String? newValue, String operationType, String hlcTimestamp, String userId, String status, int retryCount, DateTime createdAt
});




}
/// @nodoc
class _$OutboxEntryCopyWithImpl<$Res>
    implements $OutboxEntryCopyWith<$Res> {
  _$OutboxEntryCopyWithImpl(this._self, this._then);

  final OutboxEntry _self;
  final $Res Function(OutboxEntry) _then;

/// Create a copy of OutboxEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operationId = null,Object? entityType = null,Object? entityId = null,Object? fieldName = freezed,Object? oldValue = freezed,Object? newValue = freezed,Object? operationType = null,Object? hlcTimestamp = null,Object? userId = null,Object? status = null,Object? retryCount = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,fieldName: freezed == fieldName ? _self.fieldName : fieldName // ignore: cast_nullable_to_non_nullable
as String?,oldValue: freezed == oldValue ? _self.oldValue : oldValue // ignore: cast_nullable_to_non_nullable
as String?,newValue: freezed == newValue ? _self.newValue : newValue // ignore: cast_nullable_to_non_nullable
as String?,operationType: null == operationType ? _self.operationType : operationType // ignore: cast_nullable_to_non_nullable
as String,hlcTimestamp: null == hlcTimestamp ? _self.hlcTimestamp : hlcTimestamp // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OutboxEntry].
extension OutboxEntryPatterns on OutboxEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxEntry value)  $default,){
final _that = this;
switch (_that) {
case _OutboxEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxEntry value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operationId,  String entityType,  String entityId,  String? fieldName,  String? oldValue,  String? newValue,  String operationType,  String hlcTimestamp,  String userId,  String status,  int retryCount,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxEntry() when $default != null:
return $default(_that.operationId,_that.entityType,_that.entityId,_that.fieldName,_that.oldValue,_that.newValue,_that.operationType,_that.hlcTimestamp,_that.userId,_that.status,_that.retryCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operationId,  String entityType,  String entityId,  String? fieldName,  String? oldValue,  String? newValue,  String operationType,  String hlcTimestamp,  String userId,  String status,  int retryCount,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _OutboxEntry():
return $default(_that.operationId,_that.entityType,_that.entityId,_that.fieldName,_that.oldValue,_that.newValue,_that.operationType,_that.hlcTimestamp,_that.userId,_that.status,_that.retryCount,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operationId,  String entityType,  String entityId,  String? fieldName,  String? oldValue,  String? newValue,  String operationType,  String hlcTimestamp,  String userId,  String status,  int retryCount,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OutboxEntry() when $default != null:
return $default(_that.operationId,_that.entityType,_that.entityId,_that.fieldName,_that.oldValue,_that.newValue,_that.operationType,_that.hlcTimestamp,_that.userId,_that.status,_that.retryCount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OutboxEntry implements OutboxEntry {
  const _OutboxEntry({required this.operationId, required this.entityType, required this.entityId, this.fieldName, this.oldValue, this.newValue, required this.operationType, required this.hlcTimestamp, required this.userId, this.status = 'pending', this.retryCount = 0, required this.createdAt});
  factory _OutboxEntry.fromJson(Map<String, dynamic> json) => _$OutboxEntryFromJson(json);

@override final  String operationId;
@override final  String entityType;
@override final  String entityId;
@override final  String? fieldName;
@override final  String? oldValue;
@override final  String? newValue;
@override final  String operationType;
// 'INSERT', 'UPDATE', 'DELETE'
@override final  String hlcTimestamp;
@override final  String userId;
@override@JsonKey() final  String status;
// 'pending', 'processing', 'completed', 'failed'
@override@JsonKey() final  int retryCount;
@override final  DateTime createdAt;

/// Create a copy of OutboxEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxEntryCopyWith<_OutboxEntry> get copyWith => __$OutboxEntryCopyWithImpl<_OutboxEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OutboxEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxEntry&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.fieldName, fieldName) || other.fieldName == fieldName)&&(identical(other.oldValue, oldValue) || other.oldValue == oldValue)&&(identical(other.newValue, newValue) || other.newValue == newValue)&&(identical(other.operationType, operationType) || other.operationType == operationType)&&(identical(other.hlcTimestamp, hlcTimestamp) || other.hlcTimestamp == hlcTimestamp)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.status, status) || other.status == status)&&(identical(other.retryCount, retryCount) || other.retryCount == retryCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,operationId,entityType,entityId,fieldName,oldValue,newValue,operationType,hlcTimestamp,userId,status,retryCount,createdAt);

@override
String toString() {
  return 'OutboxEntry(operationId: $operationId, entityType: $entityType, entityId: $entityId, fieldName: $fieldName, oldValue: $oldValue, newValue: $newValue, operationType: $operationType, hlcTimestamp: $hlcTimestamp, userId: $userId, status: $status, retryCount: $retryCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OutboxEntryCopyWith<$Res> implements $OutboxEntryCopyWith<$Res> {
  factory _$OutboxEntryCopyWith(_OutboxEntry value, $Res Function(_OutboxEntry) _then) = __$OutboxEntryCopyWithImpl;
@override @useResult
$Res call({
 String operationId, String entityType, String entityId, String? fieldName, String? oldValue, String? newValue, String operationType, String hlcTimestamp, String userId, String status, int retryCount, DateTime createdAt
});




}
/// @nodoc
class __$OutboxEntryCopyWithImpl<$Res>
    implements _$OutboxEntryCopyWith<$Res> {
  __$OutboxEntryCopyWithImpl(this._self, this._then);

  final _OutboxEntry _self;
  final $Res Function(_OutboxEntry) _then;

/// Create a copy of OutboxEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operationId = null,Object? entityType = null,Object? entityId = null,Object? fieldName = freezed,Object? oldValue = freezed,Object? newValue = freezed,Object? operationType = null,Object? hlcTimestamp = null,Object? userId = null,Object? status = null,Object? retryCount = null,Object? createdAt = null,}) {
  return _then(_OutboxEntry(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,fieldName: freezed == fieldName ? _self.fieldName : fieldName // ignore: cast_nullable_to_non_nullable
as String?,oldValue: freezed == oldValue ? _self.oldValue : oldValue // ignore: cast_nullable_to_non_nullable
as String?,newValue: freezed == newValue ? _self.newValue : newValue // ignore: cast_nullable_to_non_nullable
as String?,operationType: null == operationType ? _self.operationType : operationType // ignore: cast_nullable_to_non_nullable
as String,hlcTimestamp: null == hlcTimestamp ? _self.hlcTimestamp : hlcTimestamp // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
