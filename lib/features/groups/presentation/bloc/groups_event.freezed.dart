// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'groups_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GroupsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsEvent()';
}


}

/// @nodoc
class $GroupsEventCopyWith<$Res>  {
$GroupsEventCopyWith(GroupsEvent _, $Res Function(GroupsEvent) __);
}


/// Adds pattern-matching-related methods to [GroupsEvent].
extension GroupsEventPatterns on GroupsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadMyGroups value)?  loadMyGroups,TResult Function( CreateGroupEvent value)?  createGroup,TResult Function( JoinGroupEvent value)?  joinGroup,TResult Function( SelectGroupEvent value)?  selectGroup,TResult Function( UpdateMemberRoleEvent value)?  updateMemberRole,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadMyGroups() when loadMyGroups != null:
return loadMyGroups(_that);case CreateGroupEvent() when createGroup != null:
return createGroup(_that);case JoinGroupEvent() when joinGroup != null:
return joinGroup(_that);case SelectGroupEvent() when selectGroup != null:
return selectGroup(_that);case UpdateMemberRoleEvent() when updateMemberRole != null:
return updateMemberRole(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadMyGroups value)  loadMyGroups,required TResult Function( CreateGroupEvent value)  createGroup,required TResult Function( JoinGroupEvent value)  joinGroup,required TResult Function( SelectGroupEvent value)  selectGroup,required TResult Function( UpdateMemberRoleEvent value)  updateMemberRole,}){
final _that = this;
switch (_that) {
case LoadMyGroups():
return loadMyGroups(_that);case CreateGroupEvent():
return createGroup(_that);case JoinGroupEvent():
return joinGroup(_that);case SelectGroupEvent():
return selectGroup(_that);case UpdateMemberRoleEvent():
return updateMemberRole(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadMyGroups value)?  loadMyGroups,TResult? Function( CreateGroupEvent value)?  createGroup,TResult? Function( JoinGroupEvent value)?  joinGroup,TResult? Function( SelectGroupEvent value)?  selectGroup,TResult? Function( UpdateMemberRoleEvent value)?  updateMemberRole,}){
final _that = this;
switch (_that) {
case LoadMyGroups() when loadMyGroups != null:
return loadMyGroups(_that);case CreateGroupEvent() when createGroup != null:
return createGroup(_that);case JoinGroupEvent() when joinGroup != null:
return joinGroup(_that);case SelectGroupEvent() when selectGroup != null:
return selectGroup(_that);case UpdateMemberRoleEvent() when updateMemberRole != null:
return updateMemberRole(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadMyGroups,TResult Function( String name)?  createGroup,TResult Function( String joinCode)?  joinGroup,TResult Function( String groupId)?  selectGroup,TResult Function( String targetUserId,  GroupRole newRole)?  updateMemberRole,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadMyGroups() when loadMyGroups != null:
return loadMyGroups();case CreateGroupEvent() when createGroup != null:
return createGroup(_that.name);case JoinGroupEvent() when joinGroup != null:
return joinGroup(_that.joinCode);case SelectGroupEvent() when selectGroup != null:
return selectGroup(_that.groupId);case UpdateMemberRoleEvent() when updateMemberRole != null:
return updateMemberRole(_that.targetUserId,_that.newRole);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadMyGroups,required TResult Function( String name)  createGroup,required TResult Function( String joinCode)  joinGroup,required TResult Function( String groupId)  selectGroup,required TResult Function( String targetUserId,  GroupRole newRole)  updateMemberRole,}) {final _that = this;
switch (_that) {
case LoadMyGroups():
return loadMyGroups();case CreateGroupEvent():
return createGroup(_that.name);case JoinGroupEvent():
return joinGroup(_that.joinCode);case SelectGroupEvent():
return selectGroup(_that.groupId);case UpdateMemberRoleEvent():
return updateMemberRole(_that.targetUserId,_that.newRole);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadMyGroups,TResult? Function( String name)?  createGroup,TResult? Function( String joinCode)?  joinGroup,TResult? Function( String groupId)?  selectGroup,TResult? Function( String targetUserId,  GroupRole newRole)?  updateMemberRole,}) {final _that = this;
switch (_that) {
case LoadMyGroups() when loadMyGroups != null:
return loadMyGroups();case CreateGroupEvent() when createGroup != null:
return createGroup(_that.name);case JoinGroupEvent() when joinGroup != null:
return joinGroup(_that.joinCode);case SelectGroupEvent() when selectGroup != null:
return selectGroup(_that.groupId);case UpdateMemberRoleEvent() when updateMemberRole != null:
return updateMemberRole(_that.targetUserId,_that.newRole);case _:
  return null;

}
}

}

/// @nodoc


class LoadMyGroups implements GroupsEvent {
  const LoadMyGroups();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMyGroups);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsEvent.loadMyGroups()';
}


}




/// @nodoc


class CreateGroupEvent implements GroupsEvent {
  const CreateGroupEvent(this.name);
  

 final  String name;

/// Create a copy of GroupsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateGroupEventCopyWith<CreateGroupEvent> get copyWith => _$CreateGroupEventCopyWithImpl<CreateGroupEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateGroupEvent&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'GroupsEvent.createGroup(name: $name)';
}


}

/// @nodoc
abstract mixin class $CreateGroupEventCopyWith<$Res> implements $GroupsEventCopyWith<$Res> {
  factory $CreateGroupEventCopyWith(CreateGroupEvent value, $Res Function(CreateGroupEvent) _then) = _$CreateGroupEventCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$CreateGroupEventCopyWithImpl<$Res>
    implements $CreateGroupEventCopyWith<$Res> {
  _$CreateGroupEventCopyWithImpl(this._self, this._then);

  final CreateGroupEvent _self;
  final $Res Function(CreateGroupEvent) _then;

/// Create a copy of GroupsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(CreateGroupEvent(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class JoinGroupEvent implements GroupsEvent {
  const JoinGroupEvent(this.joinCode);
  

 final  String joinCode;

/// Create a copy of GroupsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinGroupEventCopyWith<JoinGroupEvent> get copyWith => _$JoinGroupEventCopyWithImpl<JoinGroupEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinGroupEvent&&(identical(other.joinCode, joinCode) || other.joinCode == joinCode));
}


@override
int get hashCode => Object.hash(runtimeType,joinCode);

@override
String toString() {
  return 'GroupsEvent.joinGroup(joinCode: $joinCode)';
}


}

/// @nodoc
abstract mixin class $JoinGroupEventCopyWith<$Res> implements $GroupsEventCopyWith<$Res> {
  factory $JoinGroupEventCopyWith(JoinGroupEvent value, $Res Function(JoinGroupEvent) _then) = _$JoinGroupEventCopyWithImpl;
@useResult
$Res call({
 String joinCode
});




}
/// @nodoc
class _$JoinGroupEventCopyWithImpl<$Res>
    implements $JoinGroupEventCopyWith<$Res> {
  _$JoinGroupEventCopyWithImpl(this._self, this._then);

  final JoinGroupEvent _self;
  final $Res Function(JoinGroupEvent) _then;

/// Create a copy of GroupsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? joinCode = null,}) {
  return _then(JoinGroupEvent(
null == joinCode ? _self.joinCode : joinCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SelectGroupEvent implements GroupsEvent {
  const SelectGroupEvent(this.groupId);
  

 final  String groupId;

/// Create a copy of GroupsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectGroupEventCopyWith<SelectGroupEvent> get copyWith => _$SelectGroupEventCopyWithImpl<SelectGroupEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectGroupEvent&&(identical(other.groupId, groupId) || other.groupId == groupId));
}


@override
int get hashCode => Object.hash(runtimeType,groupId);

@override
String toString() {
  return 'GroupsEvent.selectGroup(groupId: $groupId)';
}


}

/// @nodoc
abstract mixin class $SelectGroupEventCopyWith<$Res> implements $GroupsEventCopyWith<$Res> {
  factory $SelectGroupEventCopyWith(SelectGroupEvent value, $Res Function(SelectGroupEvent) _then) = _$SelectGroupEventCopyWithImpl;
@useResult
$Res call({
 String groupId
});




}
/// @nodoc
class _$SelectGroupEventCopyWithImpl<$Res>
    implements $SelectGroupEventCopyWith<$Res> {
  _$SelectGroupEventCopyWithImpl(this._self, this._then);

  final SelectGroupEvent _self;
  final $Res Function(SelectGroupEvent) _then;

/// Create a copy of GroupsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupId = null,}) {
  return _then(SelectGroupEvent(
null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateMemberRoleEvent implements GroupsEvent {
  const UpdateMemberRoleEvent(this.targetUserId, this.newRole);
  

 final  String targetUserId;
 final  GroupRole newRole;

/// Create a copy of GroupsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateMemberRoleEventCopyWith<UpdateMemberRoleEvent> get copyWith => _$UpdateMemberRoleEventCopyWithImpl<UpdateMemberRoleEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateMemberRoleEvent&&(identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId)&&(identical(other.newRole, newRole) || other.newRole == newRole));
}


@override
int get hashCode => Object.hash(runtimeType,targetUserId,newRole);

@override
String toString() {
  return 'GroupsEvent.updateMemberRole(targetUserId: $targetUserId, newRole: $newRole)';
}


}

/// @nodoc
abstract mixin class $UpdateMemberRoleEventCopyWith<$Res> implements $GroupsEventCopyWith<$Res> {
  factory $UpdateMemberRoleEventCopyWith(UpdateMemberRoleEvent value, $Res Function(UpdateMemberRoleEvent) _then) = _$UpdateMemberRoleEventCopyWithImpl;
@useResult
$Res call({
 String targetUserId, GroupRole newRole
});




}
/// @nodoc
class _$UpdateMemberRoleEventCopyWithImpl<$Res>
    implements $UpdateMemberRoleEventCopyWith<$Res> {
  _$UpdateMemberRoleEventCopyWithImpl(this._self, this._then);

  final UpdateMemberRoleEvent _self;
  final $Res Function(UpdateMemberRoleEvent) _then;

/// Create a copy of GroupsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? targetUserId = null,Object? newRole = null,}) {
  return _then(UpdateMemberRoleEvent(
null == targetUserId ? _self.targetUserId : targetUserId // ignore: cast_nullable_to_non_nullable
as String,null == newRole ? _self.newRole : newRole // ignore: cast_nullable_to_non_nullable
as GroupRole,
  ));
}


}

// dart format on
