// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_status_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncStatusEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncStatusEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SyncStatusEvent()';
}


}

/// @nodoc
class $SyncStatusEventCopyWith<$Res>  {
$SyncStatusEventCopyWith(SyncStatusEvent _, $Res Function(SyncStatusEvent) __);
}


/// Adds pattern-matching-related methods to [SyncStatusEvent].
extension SyncStatusEventPatterns on SyncStatusEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _SyncStarted value)?  syncStarted,TResult Function( _SyncCompleted value)?  syncCompleted,TResult Function( _SyncFailed value)?  syncFailed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _SyncStarted() when syncStarted != null:
return syncStarted(_that);case _SyncCompleted() when syncCompleted != null:
return syncCompleted(_that);case _SyncFailed() when syncFailed != null:
return syncFailed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _SyncStarted value)  syncStarted,required TResult Function( _SyncCompleted value)  syncCompleted,required TResult Function( _SyncFailed value)  syncFailed,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _SyncStarted():
return syncStarted(_that);case _SyncCompleted():
return syncCompleted(_that);case _SyncFailed():
return syncFailed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _SyncStarted value)?  syncStarted,TResult? Function( _SyncCompleted value)?  syncCompleted,TResult? Function( _SyncFailed value)?  syncFailed,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _SyncStarted() when syncStarted != null:
return syncStarted(_that);case _SyncCompleted() when syncCompleted != null:
return syncCompleted(_that);case _SyncFailed() when syncFailed != null:
return syncFailed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  syncStarted,TResult Function()?  syncCompleted,TResult Function( String error)?  syncFailed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _SyncStarted() when syncStarted != null:
return syncStarted();case _SyncCompleted() when syncCompleted != null:
return syncCompleted();case _SyncFailed() when syncFailed != null:
return syncFailed(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  syncStarted,required TResult Function()  syncCompleted,required TResult Function( String error)  syncFailed,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _SyncStarted():
return syncStarted();case _SyncCompleted():
return syncCompleted();case _SyncFailed():
return syncFailed(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  syncStarted,TResult? Function()?  syncCompleted,TResult? Function( String error)?  syncFailed,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _SyncStarted() when syncStarted != null:
return syncStarted();case _SyncCompleted() when syncCompleted != null:
return syncCompleted();case _SyncFailed() when syncFailed != null:
return syncFailed(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements SyncStatusEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SyncStatusEvent.started()';
}


}




/// @nodoc


class _SyncStarted implements SyncStatusEvent {
  const _SyncStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SyncStatusEvent.syncStarted()';
}


}




/// @nodoc


class _SyncCompleted implements SyncStatusEvent {
  const _SyncCompleted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncCompleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SyncStatusEvent.syncCompleted()';
}


}




/// @nodoc


class _SyncFailed implements SyncStatusEvent {
  const _SyncFailed(this.error);
  

 final  String error;

/// Create a copy of SyncStatusEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncFailedCopyWith<_SyncFailed> get copyWith => __$SyncFailedCopyWithImpl<_SyncFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncFailed&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'SyncStatusEvent.syncFailed(error: $error)';
}


}

/// @nodoc
abstract mixin class _$SyncFailedCopyWith<$Res> implements $SyncStatusEventCopyWith<$Res> {
  factory _$SyncFailedCopyWith(_SyncFailed value, $Res Function(_SyncFailed) _then) = __$SyncFailedCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class __$SyncFailedCopyWithImpl<$Res>
    implements _$SyncFailedCopyWith<$Res> {
  __$SyncFailedCopyWithImpl(this._self, this._then);

  final _SyncFailed _self;
  final $Res Function(_SyncFailed) _then;

/// Create a copy of SyncStatusEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(_SyncFailed(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SyncStatusState {

 SyncStateStatus get status; DateTime? get lastSyncTime; String? get lastErrorMessage; Conflict? get pendingConflict;
/// Create a copy of SyncStatusState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncStatusStateCopyWith<SyncStatusState> get copyWith => _$SyncStatusStateCopyWithImpl<SyncStatusState>(this as SyncStatusState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncStatusState&&(identical(other.status, status) || other.status == status)&&(identical(other.lastSyncTime, lastSyncTime) || other.lastSyncTime == lastSyncTime)&&(identical(other.lastErrorMessage, lastErrorMessage) || other.lastErrorMessage == lastErrorMessage)&&(identical(other.pendingConflict, pendingConflict) || other.pendingConflict == pendingConflict));
}


@override
int get hashCode => Object.hash(runtimeType,status,lastSyncTime,lastErrorMessage,pendingConflict);

@override
String toString() {
  return 'SyncStatusState(status: $status, lastSyncTime: $lastSyncTime, lastErrorMessage: $lastErrorMessage, pendingConflict: $pendingConflict)';
}


}

/// @nodoc
abstract mixin class $SyncStatusStateCopyWith<$Res>  {
  factory $SyncStatusStateCopyWith(SyncStatusState value, $Res Function(SyncStatusState) _then) = _$SyncStatusStateCopyWithImpl;
@useResult
$Res call({
 SyncStateStatus status, DateTime? lastSyncTime, String? lastErrorMessage, Conflict? pendingConflict
});


$ConflictCopyWith<$Res>? get pendingConflict;

}
/// @nodoc
class _$SyncStatusStateCopyWithImpl<$Res>
    implements $SyncStatusStateCopyWith<$Res> {
  _$SyncStatusStateCopyWithImpl(this._self, this._then);

  final SyncStatusState _self;
  final $Res Function(SyncStatusState) _then;

/// Create a copy of SyncStatusState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? lastSyncTime = freezed,Object? lastErrorMessage = freezed,Object? pendingConflict = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SyncStateStatus,lastSyncTime: freezed == lastSyncTime ? _self.lastSyncTime : lastSyncTime // ignore: cast_nullable_to_non_nullable
as DateTime?,lastErrorMessage: freezed == lastErrorMessage ? _self.lastErrorMessage : lastErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,pendingConflict: freezed == pendingConflict ? _self.pendingConflict : pendingConflict // ignore: cast_nullable_to_non_nullable
as Conflict?,
  ));
}
/// Create a copy of SyncStatusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConflictCopyWith<$Res>? get pendingConflict {
    if (_self.pendingConflict == null) {
    return null;
  }

  return $ConflictCopyWith<$Res>(_self.pendingConflict!, (value) {
    return _then(_self.copyWith(pendingConflict: value));
  });
}
}


/// Adds pattern-matching-related methods to [SyncStatusState].
extension SyncStatusStatePatterns on SyncStatusState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncStatusState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncStatusState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncStatusState value)  $default,){
final _that = this;
switch (_that) {
case _SyncStatusState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncStatusState value)?  $default,){
final _that = this;
switch (_that) {
case _SyncStatusState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SyncStateStatus status,  DateTime? lastSyncTime,  String? lastErrorMessage,  Conflict? pendingConflict)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncStatusState() when $default != null:
return $default(_that.status,_that.lastSyncTime,_that.lastErrorMessage,_that.pendingConflict);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SyncStateStatus status,  DateTime? lastSyncTime,  String? lastErrorMessage,  Conflict? pendingConflict)  $default,) {final _that = this;
switch (_that) {
case _SyncStatusState():
return $default(_that.status,_that.lastSyncTime,_that.lastErrorMessage,_that.pendingConflict);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SyncStateStatus status,  DateTime? lastSyncTime,  String? lastErrorMessage,  Conflict? pendingConflict)?  $default,) {final _that = this;
switch (_that) {
case _SyncStatusState() when $default != null:
return $default(_that.status,_that.lastSyncTime,_that.lastErrorMessage,_that.pendingConflict);case _:
  return null;

}
}

}

/// @nodoc


class _SyncStatusState implements SyncStatusState {
  const _SyncStatusState({this.status = SyncStateStatus.idle, this.lastSyncTime, this.lastErrorMessage, this.pendingConflict});
  

@override@JsonKey() final  SyncStateStatus status;
@override final  DateTime? lastSyncTime;
@override final  String? lastErrorMessage;
@override final  Conflict? pendingConflict;

/// Create a copy of SyncStatusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncStatusStateCopyWith<_SyncStatusState> get copyWith => __$SyncStatusStateCopyWithImpl<_SyncStatusState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncStatusState&&(identical(other.status, status) || other.status == status)&&(identical(other.lastSyncTime, lastSyncTime) || other.lastSyncTime == lastSyncTime)&&(identical(other.lastErrorMessage, lastErrorMessage) || other.lastErrorMessage == lastErrorMessage)&&(identical(other.pendingConflict, pendingConflict) || other.pendingConflict == pendingConflict));
}


@override
int get hashCode => Object.hash(runtimeType,status,lastSyncTime,lastErrorMessage,pendingConflict);

@override
String toString() {
  return 'SyncStatusState(status: $status, lastSyncTime: $lastSyncTime, lastErrorMessage: $lastErrorMessage, pendingConflict: $pendingConflict)';
}


}

/// @nodoc
abstract mixin class _$SyncStatusStateCopyWith<$Res> implements $SyncStatusStateCopyWith<$Res> {
  factory _$SyncStatusStateCopyWith(_SyncStatusState value, $Res Function(_SyncStatusState) _then) = __$SyncStatusStateCopyWithImpl;
@override @useResult
$Res call({
 SyncStateStatus status, DateTime? lastSyncTime, String? lastErrorMessage, Conflict? pendingConflict
});


@override $ConflictCopyWith<$Res>? get pendingConflict;

}
/// @nodoc
class __$SyncStatusStateCopyWithImpl<$Res>
    implements _$SyncStatusStateCopyWith<$Res> {
  __$SyncStatusStateCopyWithImpl(this._self, this._then);

  final _SyncStatusState _self;
  final $Res Function(_SyncStatusState) _then;

/// Create a copy of SyncStatusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? lastSyncTime = freezed,Object? lastErrorMessage = freezed,Object? pendingConflict = freezed,}) {
  return _then(_SyncStatusState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SyncStateStatus,lastSyncTime: freezed == lastSyncTime ? _self.lastSyncTime : lastSyncTime // ignore: cast_nullable_to_non_nullable
as DateTime?,lastErrorMessage: freezed == lastErrorMessage ? _self.lastErrorMessage : lastErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,pendingConflict: freezed == pendingConflict ? _self.pendingConflict : pendingConflict // ignore: cast_nullable_to_non_nullable
as Conflict?,
  ));
}

/// Create a copy of SyncStatusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConflictCopyWith<$Res>? get pendingConflict {
    if (_self.pendingConflict == null) {
    return null;
  }

  return $ConflictCopyWith<$Res>(_self.pendingConflict!, (value) {
    return _then(_self.copyWith(pendingConflict: value));
  });
}
}

// dart format on
