// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'custom_form_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomFormState {

 FormGroup get form; List<List<CustomFormField>> get fields; CustomFormStatus get status;
/// Create a copy of CustomFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomFormStateCopyWith<CustomFormState> get copyWith => _$CustomFormStateCopyWithImpl<CustomFormState>(this as CustomFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomFormState&&(identical(other.form, form) || other.form == form)&&const DeepCollectionEquality().equals(other.fields, fields)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,form,const DeepCollectionEquality().hash(fields),status);

@override
String toString() {
  return 'CustomFormState(form: $form, fields: $fields, status: $status)';
}


}

/// @nodoc
abstract mixin class $CustomFormStateCopyWith<$Res>  {
  factory $CustomFormStateCopyWith(CustomFormState value, $Res Function(CustomFormState) _then) = _$CustomFormStateCopyWithImpl;
@useResult
$Res call({
 FormGroup form, List<List<CustomFormField>> fields, CustomFormStatus status
});




}
/// @nodoc
class _$CustomFormStateCopyWithImpl<$Res>
    implements $CustomFormStateCopyWith<$Res> {
  _$CustomFormStateCopyWithImpl(this._self, this._then);

  final CustomFormState _self;
  final $Res Function(CustomFormState) _then;

/// Create a copy of CustomFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? form = null,Object? fields = null,Object? status = null,}) {
  return _then(_self.copyWith(
form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as FormGroup,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<List<CustomFormField>>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CustomFormStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomFormState].
extension CustomFormStatePatterns on CustomFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomFormState value)  $default,){
final _that = this;
switch (_that) {
case _CustomFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomFormState value)?  $default,){
final _that = this;
switch (_that) {
case _CustomFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FormGroup form,  List<List<CustomFormField>> fields,  CustomFormStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomFormState() when $default != null:
return $default(_that.form,_that.fields,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FormGroup form,  List<List<CustomFormField>> fields,  CustomFormStatus status)  $default,) {final _that = this;
switch (_that) {
case _CustomFormState():
return $default(_that.form,_that.fields,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FormGroup form,  List<List<CustomFormField>> fields,  CustomFormStatus status)?  $default,) {final _that = this;
switch (_that) {
case _CustomFormState() when $default != null:
return $default(_that.form,_that.fields,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _CustomFormState implements CustomFormState {
  const _CustomFormState({required this.form, required final  List<List<CustomFormField>> fields, required this.status}): _fields = fields;
  

@override final  FormGroup form;
 final  List<List<CustomFormField>> _fields;
@override List<List<CustomFormField>> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

@override final  CustomFormStatus status;

/// Create a copy of CustomFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomFormStateCopyWith<_CustomFormState> get copyWith => __$CustomFormStateCopyWithImpl<_CustomFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomFormState&&(identical(other.form, form) || other.form == form)&&const DeepCollectionEquality().equals(other._fields, _fields)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,form,const DeepCollectionEquality().hash(_fields),status);

@override
String toString() {
  return 'CustomFormState(form: $form, fields: $fields, status: $status)';
}


}

/// @nodoc
abstract mixin class _$CustomFormStateCopyWith<$Res> implements $CustomFormStateCopyWith<$Res> {
  factory _$CustomFormStateCopyWith(_CustomFormState value, $Res Function(_CustomFormState) _then) = __$CustomFormStateCopyWithImpl;
@override @useResult
$Res call({
 FormGroup form, List<List<CustomFormField>> fields, CustomFormStatus status
});




}
/// @nodoc
class __$CustomFormStateCopyWithImpl<$Res>
    implements _$CustomFormStateCopyWith<$Res> {
  __$CustomFormStateCopyWithImpl(this._self, this._then);

  final _CustomFormState _self;
  final $Res Function(_CustomFormState) _then;

/// Create a copy of CustomFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? form = null,Object? fields = null,Object? status = null,}) {
  return _then(_CustomFormState(
form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as FormGroup,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<List<CustomFormField>>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CustomFormStatus,
  ));
}


}

// dart format on
