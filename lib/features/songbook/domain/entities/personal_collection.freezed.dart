// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personal_collection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PersonalCollection {

 String get id; String get name; String? get description; String get ownerId; List<String> get songIds; String get syncStatus; int get version;
/// Create a copy of PersonalCollection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalCollectionCopyWith<PersonalCollection> get copyWith => _$PersonalCollectionCopyWithImpl<PersonalCollection>(this as PersonalCollection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalCollection&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&const DeepCollectionEquality().equals(other.songIds, songIds)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,ownerId,const DeepCollectionEquality().hash(songIds),syncStatus,version);

@override
String toString() {
  return 'PersonalCollection(id: $id, name: $name, description: $description, ownerId: $ownerId, songIds: $songIds, syncStatus: $syncStatus, version: $version)';
}


}

/// @nodoc
abstract mixin class $PersonalCollectionCopyWith<$Res>  {
  factory $PersonalCollectionCopyWith(PersonalCollection value, $Res Function(PersonalCollection) _then) = _$PersonalCollectionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String ownerId, List<String> songIds, String syncStatus, int version
});




}
/// @nodoc
class _$PersonalCollectionCopyWithImpl<$Res>
    implements $PersonalCollectionCopyWith<$Res> {
  _$PersonalCollectionCopyWithImpl(this._self, this._then);

  final PersonalCollection _self;
  final $Res Function(PersonalCollection) _then;

/// Create a copy of PersonalCollection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? ownerId = null,Object? songIds = null,Object? syncStatus = null,Object? version = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,songIds: null == songIds ? _self.songIds : songIds // ignore: cast_nullable_to_non_nullable
as List<String>,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalCollection].
extension PersonalCollectionPatterns on PersonalCollection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonalCollection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonalCollection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonalCollection value)  $default,){
final _that = this;
switch (_that) {
case _PersonalCollection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonalCollection value)?  $default,){
final _that = this;
switch (_that) {
case _PersonalCollection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String ownerId,  List<String> songIds,  String syncStatus,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonalCollection() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.ownerId,_that.songIds,_that.syncStatus,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String ownerId,  List<String> songIds,  String syncStatus,  int version)  $default,) {final _that = this;
switch (_that) {
case _PersonalCollection():
return $default(_that.id,_that.name,_that.description,_that.ownerId,_that.songIds,_that.syncStatus,_that.version);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String ownerId,  List<String> songIds,  String syncStatus,  int version)?  $default,) {final _that = this;
switch (_that) {
case _PersonalCollection() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.ownerId,_that.songIds,_that.syncStatus,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _PersonalCollection implements PersonalCollection {
  const _PersonalCollection({required this.id, required this.name, this.description, required this.ownerId, final  List<String> songIds = const [], required this.syncStatus, this.version = 1}): _songIds = songIds;
  

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String ownerId;
 final  List<String> _songIds;
@override@JsonKey() List<String> get songIds {
  if (_songIds is EqualUnmodifiableListView) return _songIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_songIds);
}

@override final  String syncStatus;
@override@JsonKey() final  int version;

/// Create a copy of PersonalCollection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonalCollectionCopyWith<_PersonalCollection> get copyWith => __$PersonalCollectionCopyWithImpl<_PersonalCollection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonalCollection&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&const DeepCollectionEquality().equals(other._songIds, _songIds)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,ownerId,const DeepCollectionEquality().hash(_songIds),syncStatus,version);

@override
String toString() {
  return 'PersonalCollection(id: $id, name: $name, description: $description, ownerId: $ownerId, songIds: $songIds, syncStatus: $syncStatus, version: $version)';
}


}

/// @nodoc
abstract mixin class _$PersonalCollectionCopyWith<$Res> implements $PersonalCollectionCopyWith<$Res> {
  factory _$PersonalCollectionCopyWith(_PersonalCollection value, $Res Function(_PersonalCollection) _then) = __$PersonalCollectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String ownerId, List<String> songIds, String syncStatus, int version
});




}
/// @nodoc
class __$PersonalCollectionCopyWithImpl<$Res>
    implements _$PersonalCollectionCopyWith<$Res> {
  __$PersonalCollectionCopyWithImpl(this._self, this._then);

  final _PersonalCollection _self;
  final $Res Function(_PersonalCollection) _then;

/// Create a copy of PersonalCollection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? ownerId = null,Object? songIds = null,Object? syncStatus = null,Object? version = null,}) {
  return _then(_PersonalCollection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,songIds: null == songIds ? _self._songIds : songIds // ignore: cast_nullable_to_non_nullable
as List<String>,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
