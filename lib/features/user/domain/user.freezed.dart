// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$User {

 int get id; String get name; String get lastName; String get email; DateTime get birthDate; List<UserLocation> get locations;
/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserCopyWith<User> get copyWith => _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is User&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other.locations, locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,lastName,email,birthDate,const DeepCollectionEquality().hash(locations));

@override
String toString() {
  return 'User(id: $id, name: $name, lastName: $lastName, email: $email, birthDate: $birthDate, locations: $locations)';
}


}

/// @nodoc
abstract mixin class $UserCopyWith<$Res>  {
  factory $UserCopyWith(User value, $Res Function(User) _then) = _$UserCopyWithImpl;
@useResult
$Res call({
 int id, String name, String lastName, String email, DateTime birthDate, List<UserLocation> locations
});




}
/// @nodoc
class _$UserCopyWithImpl<$Res>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? lastName = null,Object? email = null,Object? birthDate = null,Object? locations = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<UserLocation>,
  ));
}

}


/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _User value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _User() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _User value)  $default,){
final _that = this;
switch (_that) {
case _User():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _User value)?  $default,){
final _that = this;
switch (_that) {
case _User() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String lastName,  String email,  DateTime birthDate,  List<UserLocation> locations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.id,_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String lastName,  String email,  DateTime birthDate,  List<UserLocation> locations)  $default,) {final _that = this;
switch (_that) {
case _User():
return $default(_that.id,_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String lastName,  String email,  DateTime birthDate,  List<UserLocation> locations)?  $default,) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.id,_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _User implements User {
  const _User({required this.id, required this.name, required this.lastName, required this.email, required this.birthDate, required final  List<UserLocation> locations}): _locations = locations;
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

@override final  int id;
@override final  String name;
@override final  String lastName;
@override final  String email;
@override final  DateTime birthDate;
 final  List<UserLocation> _locations;
@override List<UserLocation> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}


/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserCopyWith<_User> get copyWith => __$UserCopyWithImpl<_User>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _User&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other._locations, _locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,lastName,email,birthDate,const DeepCollectionEquality().hash(_locations));

@override
String toString() {
  return 'User(id: $id, name: $name, lastName: $lastName, email: $email, birthDate: $birthDate, locations: $locations)';
}


}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) = __$UserCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String lastName, String email, DateTime birthDate, List<UserLocation> locations
});




}
/// @nodoc
class __$UserCopyWithImpl<$Res>
    implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? lastName = null,Object? email = null,Object? birthDate = null,Object? locations = null,}) {
  return _then(_User(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<UserLocation>,
  ));
}


}


/// @nodoc
mixin _$UserLocation {

 int get id; String get address; String get city; String get state; String? get zipCode; String get country;
/// Create a copy of UserLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserLocationCopyWith<UserLocation> get copyWith => _$UserLocationCopyWithImpl<UserLocation>(this as UserLocation, _$identity);

  /// Serializes this UserLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserLocation&&(identical(other.id, id) || other.id == id)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,address,city,state,zipCode,country);

@override
String toString() {
  return 'UserLocation(id: $id, address: $address, city: $city, state: $state, zipCode: $zipCode, country: $country)';
}


}

/// @nodoc
abstract mixin class $UserLocationCopyWith<$Res>  {
  factory $UserLocationCopyWith(UserLocation value, $Res Function(UserLocation) _then) = _$UserLocationCopyWithImpl;
@useResult
$Res call({
 int id, String address, String city, String state, String? zipCode, String country
});




}
/// @nodoc
class _$UserLocationCopyWithImpl<$Res>
    implements $UserLocationCopyWith<$Res> {
  _$UserLocationCopyWithImpl(this._self, this._then);

  final UserLocation _self;
  final $Res Function(UserLocation) _then;

/// Create a copy of UserLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? address = null,Object? city = null,Object? state = null,Object? zipCode = freezed,Object? country = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserLocation].
extension UserLocationPatterns on UserLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserLocation value)  $default,){
final _that = this;
switch (_that) {
case _UserLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserLocation value)?  $default,){
final _that = this;
switch (_that) {
case _UserLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String address,  String city,  String state,  String? zipCode,  String country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserLocation() when $default != null:
return $default(_that.id,_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String address,  String city,  String state,  String? zipCode,  String country)  $default,) {final _that = this;
switch (_that) {
case _UserLocation():
return $default(_that.id,_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String address,  String city,  String state,  String? zipCode,  String country)?  $default,) {final _that = this;
switch (_that) {
case _UserLocation() when $default != null:
return $default(_that.id,_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserLocation implements UserLocation {
  const _UserLocation({required this.id, required this.address, required this.city, required this.state, this.zipCode, required this.country});
  factory _UserLocation.fromJson(Map<String, dynamic> json) => _$UserLocationFromJson(json);

@override final  int id;
@override final  String address;
@override final  String city;
@override final  String state;
@override final  String? zipCode;
@override final  String country;

/// Create a copy of UserLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserLocationCopyWith<_UserLocation> get copyWith => __$UserLocationCopyWithImpl<_UserLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserLocationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserLocation&&(identical(other.id, id) || other.id == id)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,address,city,state,zipCode,country);

@override
String toString() {
  return 'UserLocation(id: $id, address: $address, city: $city, state: $state, zipCode: $zipCode, country: $country)';
}


}

/// @nodoc
abstract mixin class _$UserLocationCopyWith<$Res> implements $UserLocationCopyWith<$Res> {
  factory _$UserLocationCopyWith(_UserLocation value, $Res Function(_UserLocation) _then) = __$UserLocationCopyWithImpl;
@override @useResult
$Res call({
 int id, String address, String city, String state, String? zipCode, String country
});




}
/// @nodoc
class __$UserLocationCopyWithImpl<$Res>
    implements _$UserLocationCopyWith<$Res> {
  __$UserLocationCopyWithImpl(this._self, this._then);

  final _UserLocation _self;
  final $Res Function(_UserLocation) _then;

/// Create a copy of UserLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? address = null,Object? city = null,Object? state = null,Object? zipCode = freezed,Object? country = null,}) {
  return _then(_UserLocation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CreateUserDto {

 String get name; String get lastName; String get email;// ignore: invalid_annotation_target
@JsonKey(fromJson: _dateTimeFromJson) DateTime get birthDate;// ignore: invalid_annotation_target
@JsonKey(includeToJson: false) List<CreateUserLocationDto> get locations;
/// Create a copy of CreateUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateUserDtoCopyWith<CreateUserDto> get copyWith => _$CreateUserDtoCopyWithImpl<CreateUserDto>(this as CreateUserDto, _$identity);

  /// Serializes this CreateUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateUserDto&&(identical(other.name, name) || other.name == name)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other.locations, locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,lastName,email,birthDate,const DeepCollectionEquality().hash(locations));

@override
String toString() {
  return 'CreateUserDto(name: $name, lastName: $lastName, email: $email, birthDate: $birthDate, locations: $locations)';
}


}

/// @nodoc
abstract mixin class $CreateUserDtoCopyWith<$Res>  {
  factory $CreateUserDtoCopyWith(CreateUserDto value, $Res Function(CreateUserDto) _then) = _$CreateUserDtoCopyWithImpl;
@useResult
$Res call({
 String name, String lastName, String email,@JsonKey(fromJson: _dateTimeFromJson) DateTime birthDate,@JsonKey(includeToJson: false) List<CreateUserLocationDto> locations
});




}
/// @nodoc
class _$CreateUserDtoCopyWithImpl<$Res>
    implements $CreateUserDtoCopyWith<$Res> {
  _$CreateUserDtoCopyWithImpl(this._self, this._then);

  final CreateUserDto _self;
  final $Res Function(CreateUserDto) _then;

/// Create a copy of CreateUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? lastName = null,Object? email = null,Object? birthDate = null,Object? locations = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<CreateUserLocationDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateUserDto].
extension CreateUserDtoPatterns on CreateUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateUserDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String lastName,  String email, @JsonKey(fromJson: _dateTimeFromJson)  DateTime birthDate, @JsonKey(includeToJson: false)  List<CreateUserLocationDto> locations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateUserDto() when $default != null:
return $default(_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String lastName,  String email, @JsonKey(fromJson: _dateTimeFromJson)  DateTime birthDate, @JsonKey(includeToJson: false)  List<CreateUserLocationDto> locations)  $default,) {final _that = this;
switch (_that) {
case _CreateUserDto():
return $default(_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String lastName,  String email, @JsonKey(fromJson: _dateTimeFromJson)  DateTime birthDate, @JsonKey(includeToJson: false)  List<CreateUserLocationDto> locations)?  $default,) {final _that = this;
switch (_that) {
case _CreateUserDto() when $default != null:
return $default(_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateUserDto implements CreateUserDto {
  const _CreateUserDto({required this.name, required this.lastName, required this.email, @JsonKey(fromJson: _dateTimeFromJson) required this.birthDate, @JsonKey(includeToJson: false) final  List<CreateUserLocationDto> locations = const []}): _locations = locations;
  factory _CreateUserDto.fromJson(Map<String, dynamic> json) => _$CreateUserDtoFromJson(json);

@override final  String name;
@override final  String lastName;
@override final  String email;
// ignore: invalid_annotation_target
@override@JsonKey(fromJson: _dateTimeFromJson) final  DateTime birthDate;
// ignore: invalid_annotation_target
 final  List<CreateUserLocationDto> _locations;
// ignore: invalid_annotation_target
@override@JsonKey(includeToJson: false) List<CreateUserLocationDto> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}


/// Create a copy of CreateUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateUserDtoCopyWith<_CreateUserDto> get copyWith => __$CreateUserDtoCopyWithImpl<_CreateUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateUserDto&&(identical(other.name, name) || other.name == name)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other._locations, _locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,lastName,email,birthDate,const DeepCollectionEquality().hash(_locations));

@override
String toString() {
  return 'CreateUserDto(name: $name, lastName: $lastName, email: $email, birthDate: $birthDate, locations: $locations)';
}


}

/// @nodoc
abstract mixin class _$CreateUserDtoCopyWith<$Res> implements $CreateUserDtoCopyWith<$Res> {
  factory _$CreateUserDtoCopyWith(_CreateUserDto value, $Res Function(_CreateUserDto) _then) = __$CreateUserDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, String lastName, String email,@JsonKey(fromJson: _dateTimeFromJson) DateTime birthDate,@JsonKey(includeToJson: false) List<CreateUserLocationDto> locations
});




}
/// @nodoc
class __$CreateUserDtoCopyWithImpl<$Res>
    implements _$CreateUserDtoCopyWith<$Res> {
  __$CreateUserDtoCopyWithImpl(this._self, this._then);

  final _CreateUserDto _self;
  final $Res Function(_CreateUserDto) _then;

/// Create a copy of CreateUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? lastName = null,Object? email = null,Object? birthDate = null,Object? locations = null,}) {
  return _then(_CreateUserDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<CreateUserLocationDto>,
  ));
}


}


/// @nodoc
mixin _$UpdateUserDto {

 int get id; String? get name; String? get lastName; String? get email;// ignore: invalid_annotation_target
@JsonKey(fromJson: _dateTimeFromJson) DateTime? get birthDate; List<UpdateUserLocationDto> get locations;
/// Create a copy of UpdateUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateUserDtoCopyWith<UpdateUserDto> get copyWith => _$UpdateUserDtoCopyWithImpl<UpdateUserDto>(this as UpdateUserDto, _$identity);

  /// Serializes this UpdateUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other.locations, locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,lastName,email,birthDate,const DeepCollectionEquality().hash(locations));

@override
String toString() {
  return 'UpdateUserDto(id: $id, name: $name, lastName: $lastName, email: $email, birthDate: $birthDate, locations: $locations)';
}


}

/// @nodoc
abstract mixin class $UpdateUserDtoCopyWith<$Res>  {
  factory $UpdateUserDtoCopyWith(UpdateUserDto value, $Res Function(UpdateUserDto) _then) = _$UpdateUserDtoCopyWithImpl;
@useResult
$Res call({
 int id, String? name, String? lastName, String? email,@JsonKey(fromJson: _dateTimeFromJson) DateTime? birthDate, List<UpdateUserLocationDto> locations
});




}
/// @nodoc
class _$UpdateUserDtoCopyWithImpl<$Res>
    implements $UpdateUserDtoCopyWith<$Res> {
  _$UpdateUserDtoCopyWithImpl(this._self, this._then);

  final UpdateUserDto _self;
  final $Res Function(UpdateUserDto) _then;

/// Create a copy of UpdateUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? lastName = freezed,Object? email = freezed,Object? birthDate = freezed,Object? locations = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime?,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<UpdateUserLocationDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateUserDto].
extension UpdateUserDtoPatterns on UpdateUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateUserDto value)  $default,){
final _that = this;
switch (_that) {
case _UpdateUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? name,  String? lastName,  String? email, @JsonKey(fromJson: _dateTimeFromJson)  DateTime? birthDate,  List<UpdateUserLocationDto> locations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateUserDto() when $default != null:
return $default(_that.id,_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? name,  String? lastName,  String? email, @JsonKey(fromJson: _dateTimeFromJson)  DateTime? birthDate,  List<UpdateUserLocationDto> locations)  $default,) {final _that = this;
switch (_that) {
case _UpdateUserDto():
return $default(_that.id,_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? name,  String? lastName,  String? email, @JsonKey(fromJson: _dateTimeFromJson)  DateTime? birthDate,  List<UpdateUserLocationDto> locations)?  $default,) {final _that = this;
switch (_that) {
case _UpdateUserDto() when $default != null:
return $default(_that.id,_that.name,_that.lastName,_that.email,_that.birthDate,_that.locations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateUserDto implements UpdateUserDto {
  const _UpdateUserDto({required this.id, this.name, this.lastName, this.email, @JsonKey(fromJson: _dateTimeFromJson) this.birthDate, final  List<UpdateUserLocationDto> locations = const []}): _locations = locations;
  factory _UpdateUserDto.fromJson(Map<String, dynamic> json) => _$UpdateUserDtoFromJson(json);

@override final  int id;
@override final  String? name;
@override final  String? lastName;
@override final  String? email;
// ignore: invalid_annotation_target
@override@JsonKey(fromJson: _dateTimeFromJson) final  DateTime? birthDate;
 final  List<UpdateUserLocationDto> _locations;
@override@JsonKey() List<UpdateUserLocationDto> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}


/// Create a copy of UpdateUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateUserDtoCopyWith<_UpdateUserDto> get copyWith => __$UpdateUserDtoCopyWithImpl<_UpdateUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other._locations, _locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,lastName,email,birthDate,const DeepCollectionEquality().hash(_locations));

@override
String toString() {
  return 'UpdateUserDto(id: $id, name: $name, lastName: $lastName, email: $email, birthDate: $birthDate, locations: $locations)';
}


}

/// @nodoc
abstract mixin class _$UpdateUserDtoCopyWith<$Res> implements $UpdateUserDtoCopyWith<$Res> {
  factory _$UpdateUserDtoCopyWith(_UpdateUserDto value, $Res Function(_UpdateUserDto) _then) = __$UpdateUserDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String? name, String? lastName, String? email,@JsonKey(fromJson: _dateTimeFromJson) DateTime? birthDate, List<UpdateUserLocationDto> locations
});




}
/// @nodoc
class __$UpdateUserDtoCopyWithImpl<$Res>
    implements _$UpdateUserDtoCopyWith<$Res> {
  __$UpdateUserDtoCopyWithImpl(this._self, this._then);

  final _UpdateUserDto _self;
  final $Res Function(_UpdateUserDto) _then;

/// Create a copy of UpdateUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? lastName = freezed,Object? email = freezed,Object? birthDate = freezed,Object? locations = null,}) {
  return _then(_UpdateUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime?,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<UpdateUserLocationDto>,
  ));
}


}


/// @nodoc
mixin _$CreateUserLocationDto {

 String get address; String get city; String get state; String? get zipCode; String get country;
/// Create a copy of CreateUserLocationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateUserLocationDtoCopyWith<CreateUserLocationDto> get copyWith => _$CreateUserLocationDtoCopyWithImpl<CreateUserLocationDto>(this as CreateUserLocationDto, _$identity);

  /// Serializes this CreateUserLocationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateUserLocationDto&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,city,state,zipCode,country);

@override
String toString() {
  return 'CreateUserLocationDto(address: $address, city: $city, state: $state, zipCode: $zipCode, country: $country)';
}


}

/// @nodoc
abstract mixin class $CreateUserLocationDtoCopyWith<$Res>  {
  factory $CreateUserLocationDtoCopyWith(CreateUserLocationDto value, $Res Function(CreateUserLocationDto) _then) = _$CreateUserLocationDtoCopyWithImpl;
@useResult
$Res call({
 String address, String city, String state, String? zipCode, String country
});




}
/// @nodoc
class _$CreateUserLocationDtoCopyWithImpl<$Res>
    implements $CreateUserLocationDtoCopyWith<$Res> {
  _$CreateUserLocationDtoCopyWithImpl(this._self, this._then);

  final CreateUserLocationDto _self;
  final $Res Function(CreateUserLocationDto) _then;

/// Create a copy of CreateUserLocationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = null,Object? city = null,Object? state = null,Object? zipCode = freezed,Object? country = null,}) {
  return _then(_self.copyWith(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateUserLocationDto].
extension CreateUserLocationDtoPatterns on CreateUserLocationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateUserLocationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateUserLocationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateUserLocationDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateUserLocationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateUserLocationDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateUserLocationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String address,  String city,  String state,  String? zipCode,  String country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateUserLocationDto() when $default != null:
return $default(_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String address,  String city,  String state,  String? zipCode,  String country)  $default,) {final _that = this;
switch (_that) {
case _CreateUserLocationDto():
return $default(_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String address,  String city,  String state,  String? zipCode,  String country)?  $default,) {final _that = this;
switch (_that) {
case _CreateUserLocationDto() when $default != null:
return $default(_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateUserLocationDto implements CreateUserLocationDto {
  const _CreateUserLocationDto({required this.address, required this.city, required this.state, this.zipCode, required this.country});
  factory _CreateUserLocationDto.fromJson(Map<String, dynamic> json) => _$CreateUserLocationDtoFromJson(json);

@override final  String address;
@override final  String city;
@override final  String state;
@override final  String? zipCode;
@override final  String country;

/// Create a copy of CreateUserLocationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateUserLocationDtoCopyWith<_CreateUserLocationDto> get copyWith => __$CreateUserLocationDtoCopyWithImpl<_CreateUserLocationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateUserLocationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateUserLocationDto&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,city,state,zipCode,country);

@override
String toString() {
  return 'CreateUserLocationDto(address: $address, city: $city, state: $state, zipCode: $zipCode, country: $country)';
}


}

/// @nodoc
abstract mixin class _$CreateUserLocationDtoCopyWith<$Res> implements $CreateUserLocationDtoCopyWith<$Res> {
  factory _$CreateUserLocationDtoCopyWith(_CreateUserLocationDto value, $Res Function(_CreateUserLocationDto) _then) = __$CreateUserLocationDtoCopyWithImpl;
@override @useResult
$Res call({
 String address, String city, String state, String? zipCode, String country
});




}
/// @nodoc
class __$CreateUserLocationDtoCopyWithImpl<$Res>
    implements _$CreateUserLocationDtoCopyWith<$Res> {
  __$CreateUserLocationDtoCopyWithImpl(this._self, this._then);

  final _CreateUserLocationDto _self;
  final $Res Function(_CreateUserLocationDto) _then;

/// Create a copy of CreateUserLocationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = null,Object? city = null,Object? state = null,Object? zipCode = freezed,Object? country = null,}) {
  return _then(_CreateUserLocationDto(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UpdateUserLocationDto {

 int get id; String? get address; String? get city; String? get state; String? get zipCode; String? get country;
/// Create a copy of UpdateUserLocationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateUserLocationDtoCopyWith<UpdateUserLocationDto> get copyWith => _$UpdateUserLocationDtoCopyWithImpl<UpdateUserLocationDto>(this as UpdateUserLocationDto, _$identity);

  /// Serializes this UpdateUserLocationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateUserLocationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,address,city,state,zipCode,country);

@override
String toString() {
  return 'UpdateUserLocationDto(id: $id, address: $address, city: $city, state: $state, zipCode: $zipCode, country: $country)';
}


}

/// @nodoc
abstract mixin class $UpdateUserLocationDtoCopyWith<$Res>  {
  factory $UpdateUserLocationDtoCopyWith(UpdateUserLocationDto value, $Res Function(UpdateUserLocationDto) _then) = _$UpdateUserLocationDtoCopyWithImpl;
@useResult
$Res call({
 int id, String? address, String? city, String? state, String? zipCode, String? country
});




}
/// @nodoc
class _$UpdateUserLocationDtoCopyWithImpl<$Res>
    implements $UpdateUserLocationDtoCopyWith<$Res> {
  _$UpdateUserLocationDtoCopyWithImpl(this._self, this._then);

  final UpdateUserLocationDto _self;
  final $Res Function(UpdateUserLocationDto) _then;

/// Create a copy of UpdateUserLocationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? zipCode = freezed,Object? country = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateUserLocationDto].
extension UpdateUserLocationDtoPatterns on UpdateUserLocationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateUserLocationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateUserLocationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateUserLocationDto value)  $default,){
final _that = this;
switch (_that) {
case _UpdateUserLocationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateUserLocationDto value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateUserLocationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? address,  String? city,  String? state,  String? zipCode,  String? country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateUserLocationDto() when $default != null:
return $default(_that.id,_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? address,  String? city,  String? state,  String? zipCode,  String? country)  $default,) {final _that = this;
switch (_that) {
case _UpdateUserLocationDto():
return $default(_that.id,_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? address,  String? city,  String? state,  String? zipCode,  String? country)?  $default,) {final _that = this;
switch (_that) {
case _UpdateUserLocationDto() when $default != null:
return $default(_that.id,_that.address,_that.city,_that.state,_that.zipCode,_that.country);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateUserLocationDto implements UpdateUserLocationDto {
  const _UpdateUserLocationDto({required this.id, this.address, this.city, this.state, this.zipCode, this.country});
  factory _UpdateUserLocationDto.fromJson(Map<String, dynamic> json) => _$UpdateUserLocationDtoFromJson(json);

@override final  int id;
@override final  String? address;
@override final  String? city;
@override final  String? state;
@override final  String? zipCode;
@override final  String? country;

/// Create a copy of UpdateUserLocationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateUserLocationDtoCopyWith<_UpdateUserLocationDto> get copyWith => __$UpdateUserLocationDtoCopyWithImpl<_UpdateUserLocationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateUserLocationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateUserLocationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,address,city,state,zipCode,country);

@override
String toString() {
  return 'UpdateUserLocationDto(id: $id, address: $address, city: $city, state: $state, zipCode: $zipCode, country: $country)';
}


}

/// @nodoc
abstract mixin class _$UpdateUserLocationDtoCopyWith<$Res> implements $UpdateUserLocationDtoCopyWith<$Res> {
  factory _$UpdateUserLocationDtoCopyWith(_UpdateUserLocationDto value, $Res Function(_UpdateUserLocationDto) _then) = __$UpdateUserLocationDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String? address, String? city, String? state, String? zipCode, String? country
});




}
/// @nodoc
class __$UpdateUserLocationDtoCopyWithImpl<$Res>
    implements _$UpdateUserLocationDtoCopyWith<$Res> {
  __$UpdateUserLocationDtoCopyWithImpl(this._self, this._then);

  final _UpdateUserLocationDto _self;
  final $Res Function(_UpdateUserLocationDto) _then;

/// Create a copy of UpdateUserLocationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? zipCode = freezed,Object? country = freezed,}) {
  return _then(_UpdateUserLocationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$UsersState {

 AsyncValue<List<User>> get users; List<int> get loadingIds;
/// Create a copy of UsersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersStateCopyWith<UsersState> get copyWith => _$UsersStateCopyWithImpl<UsersState>(this as UsersState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersState&&(identical(other.users, users) || other.users == users)&&const DeepCollectionEquality().equals(other.loadingIds, loadingIds));
}


@override
int get hashCode => Object.hash(runtimeType,users,const DeepCollectionEquality().hash(loadingIds));

@override
String toString() {
  return 'UsersState(users: $users, loadingIds: $loadingIds)';
}


}

/// @nodoc
abstract mixin class $UsersStateCopyWith<$Res>  {
  factory $UsersStateCopyWith(UsersState value, $Res Function(UsersState) _then) = _$UsersStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<List<User>> users, List<int> loadingIds
});




}
/// @nodoc
class _$UsersStateCopyWithImpl<$Res>
    implements $UsersStateCopyWith<$Res> {
  _$UsersStateCopyWithImpl(this._self, this._then);

  final UsersState _self;
  final $Res Function(UsersState) _then;

/// Create a copy of UsersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? users = null,Object? loadingIds = null,}) {
  return _then(_self.copyWith(
users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<User>>,loadingIds: null == loadingIds ? _self.loadingIds : loadingIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [UsersState].
extension UsersStatePatterns on UsersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UsersState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UsersState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UsersState value)  $default,){
final _that = this;
switch (_that) {
case _UsersState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UsersState value)?  $default,){
final _that = this;
switch (_that) {
case _UsersState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<List<User>> users,  List<int> loadingIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UsersState() when $default != null:
return $default(_that.users,_that.loadingIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<List<User>> users,  List<int> loadingIds)  $default,) {final _that = this;
switch (_that) {
case _UsersState():
return $default(_that.users,_that.loadingIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<List<User>> users,  List<int> loadingIds)?  $default,) {final _that = this;
switch (_that) {
case _UsersState() when $default != null:
return $default(_that.users,_that.loadingIds);case _:
  return null;

}
}

}

/// @nodoc


class _UsersState implements UsersState {
  const _UsersState({required this.users, required final  List<int> loadingIds}): _loadingIds = loadingIds;
  

@override final  AsyncValue<List<User>> users;
 final  List<int> _loadingIds;
@override List<int> get loadingIds {
  if (_loadingIds is EqualUnmodifiableListView) return _loadingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_loadingIds);
}


/// Create a copy of UsersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsersStateCopyWith<_UsersState> get copyWith => __$UsersStateCopyWithImpl<_UsersState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UsersState&&(identical(other.users, users) || other.users == users)&&const DeepCollectionEquality().equals(other._loadingIds, _loadingIds));
}


@override
int get hashCode => Object.hash(runtimeType,users,const DeepCollectionEquality().hash(_loadingIds));

@override
String toString() {
  return 'UsersState(users: $users, loadingIds: $loadingIds)';
}


}

/// @nodoc
abstract mixin class _$UsersStateCopyWith<$Res> implements $UsersStateCopyWith<$Res> {
  factory _$UsersStateCopyWith(_UsersState value, $Res Function(_UsersState) _then) = __$UsersStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<List<User>> users, List<int> loadingIds
});




}
/// @nodoc
class __$UsersStateCopyWithImpl<$Res>
    implements _$UsersStateCopyWith<$Res> {
  __$UsersStateCopyWithImpl(this._self, this._then);

  final _UsersState _self;
  final $Res Function(_UsersState) _then;

/// Create a copy of UsersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? users = null,Object? loadingIds = null,}) {
  return _then(_UsersState(
users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<User>>,loadingIds: null == loadingIds ? _self._loadingIds : loadingIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
