// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'groups_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GroupsState {

 bool get isLoading; List<Group> get myGroups; Group? get selectedGroup; List<GroupMember> get selectedGroupMembers; String? get error; String? get successMessage;
/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsStateCopyWith<GroupsState> get copyWith => _$GroupsStateCopyWithImpl<GroupsState>(this as GroupsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.myGroups, myGroups)&&(identical(other.selectedGroup, selectedGroup) || other.selectedGroup == selectedGroup)&&const DeepCollectionEquality().equals(other.selectedGroupMembers, selectedGroupMembers)&&(identical(other.error, error) || other.error == error)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(myGroups),selectedGroup,const DeepCollectionEquality().hash(selectedGroupMembers),error,successMessage);

@override
String toString() {
  return 'GroupsState(isLoading: $isLoading, myGroups: $myGroups, selectedGroup: $selectedGroup, selectedGroupMembers: $selectedGroupMembers, error: $error, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $GroupsStateCopyWith<$Res>  {
  factory $GroupsStateCopyWith(GroupsState value, $Res Function(GroupsState) _then) = _$GroupsStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<Group> myGroups, Group? selectedGroup, List<GroupMember> selectedGroupMembers, String? error, String? successMessage
});


$GroupCopyWith<$Res>? get selectedGroup;

}
/// @nodoc
class _$GroupsStateCopyWithImpl<$Res>
    implements $GroupsStateCopyWith<$Res> {
  _$GroupsStateCopyWithImpl(this._self, this._then);

  final GroupsState _self;
  final $Res Function(GroupsState) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? myGroups = null,Object? selectedGroup = freezed,Object? selectedGroupMembers = null,Object? error = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,myGroups: null == myGroups ? _self.myGroups : myGroups // ignore: cast_nullable_to_non_nullable
as List<Group>,selectedGroup: freezed == selectedGroup ? _self.selectedGroup : selectedGroup // ignore: cast_nullable_to_non_nullable
as Group?,selectedGroupMembers: null == selectedGroupMembers ? _self.selectedGroupMembers : selectedGroupMembers // ignore: cast_nullable_to_non_nullable
as List<GroupMember>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GroupCopyWith<$Res>? get selectedGroup {
    if (_self.selectedGroup == null) {
    return null;
  }

  return $GroupCopyWith<$Res>(_self.selectedGroup!, (value) {
    return _then(_self.copyWith(selectedGroup: value));
  });
}
}


/// Adds pattern-matching-related methods to [GroupsState].
extension GroupsStatePatterns on GroupsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupsState value)  $default,){
final _that = this;
switch (_that) {
case _GroupsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupsState value)?  $default,){
final _that = this;
switch (_that) {
case _GroupsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<Group> myGroups,  Group? selectedGroup,  List<GroupMember> selectedGroupMembers,  String? error,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupsState() when $default != null:
return $default(_that.isLoading,_that.myGroups,_that.selectedGroup,_that.selectedGroupMembers,_that.error,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<Group> myGroups,  Group? selectedGroup,  List<GroupMember> selectedGroupMembers,  String? error,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _GroupsState():
return $default(_that.isLoading,_that.myGroups,_that.selectedGroup,_that.selectedGroupMembers,_that.error,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<Group> myGroups,  Group? selectedGroup,  List<GroupMember> selectedGroupMembers,  String? error,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _GroupsState() when $default != null:
return $default(_that.isLoading,_that.myGroups,_that.selectedGroup,_that.selectedGroupMembers,_that.error,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _GroupsState implements GroupsState {
  const _GroupsState({this.isLoading = false, final  List<Group> myGroups = const [], this.selectedGroup, final  List<GroupMember> selectedGroupMembers = const [], this.error, this.successMessage}): _myGroups = myGroups,_selectedGroupMembers = selectedGroupMembers;
  

@override@JsonKey() final  bool isLoading;
 final  List<Group> _myGroups;
@override@JsonKey() List<Group> get myGroups {
  if (_myGroups is EqualUnmodifiableListView) return _myGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_myGroups);
}

@override final  Group? selectedGroup;
 final  List<GroupMember> _selectedGroupMembers;
@override@JsonKey() List<GroupMember> get selectedGroupMembers {
  if (_selectedGroupMembers is EqualUnmodifiableListView) return _selectedGroupMembers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedGroupMembers);
}

@override final  String? error;
@override final  String? successMessage;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupsStateCopyWith<_GroupsState> get copyWith => __$GroupsStateCopyWithImpl<_GroupsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._myGroups, _myGroups)&&(identical(other.selectedGroup, selectedGroup) || other.selectedGroup == selectedGroup)&&const DeepCollectionEquality().equals(other._selectedGroupMembers, _selectedGroupMembers)&&(identical(other.error, error) || other.error == error)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_myGroups),selectedGroup,const DeepCollectionEquality().hash(_selectedGroupMembers),error,successMessage);

@override
String toString() {
  return 'GroupsState(isLoading: $isLoading, myGroups: $myGroups, selectedGroup: $selectedGroup, selectedGroupMembers: $selectedGroupMembers, error: $error, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$GroupsStateCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory _$GroupsStateCopyWith(_GroupsState value, $Res Function(_GroupsState) _then) = __$GroupsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<Group> myGroups, Group? selectedGroup, List<GroupMember> selectedGroupMembers, String? error, String? successMessage
});


@override $GroupCopyWith<$Res>? get selectedGroup;

}
/// @nodoc
class __$GroupsStateCopyWithImpl<$Res>
    implements _$GroupsStateCopyWith<$Res> {
  __$GroupsStateCopyWithImpl(this._self, this._then);

  final _GroupsState _self;
  final $Res Function(_GroupsState) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? myGroups = null,Object? selectedGroup = freezed,Object? selectedGroupMembers = null,Object? error = freezed,Object? successMessage = freezed,}) {
  return _then(_GroupsState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,myGroups: null == myGroups ? _self._myGroups : myGroups // ignore: cast_nullable_to_non_nullable
as List<Group>,selectedGroup: freezed == selectedGroup ? _self.selectedGroup : selectedGroup // ignore: cast_nullable_to_non_nullable
as Group?,selectedGroupMembers: null == selectedGroupMembers ? _self._selectedGroupMembers : selectedGroupMembers // ignore: cast_nullable_to_non_nullable
as List<GroupMember>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GroupCopyWith<$Res>? get selectedGroup {
    if (_self.selectedGroup == null) {
    return null;
  }

  return $GroupCopyWith<$Res>(_self.selectedGroup!, (value) {
    return _then(_self.copyWith(selectedGroup: value));
  });
}
}

// dart format on
