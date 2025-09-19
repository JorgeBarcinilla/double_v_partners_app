// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'custom_datepicker_widget.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomDatePickerConfig {

 bool get disabled; CustomInputConfig? get fieldConfig; DateTime? get value; String? get format; DateTime? get minDate; DateTime? get maxDate; void Function(DateTime?)? get onChanged;
/// Create a copy of CustomDatePickerConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomDatePickerConfigCopyWith<CustomDatePickerConfig> get copyWith => _$CustomDatePickerConfigCopyWithImpl<CustomDatePickerConfig>(this as CustomDatePickerConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomDatePickerConfig&&(identical(other.disabled, disabled) || other.disabled == disabled)&&(identical(other.fieldConfig, fieldConfig) || other.fieldConfig == fieldConfig)&&(identical(other.value, value) || other.value == value)&&(identical(other.format, format) || other.format == format)&&(identical(other.minDate, minDate) || other.minDate == minDate)&&(identical(other.maxDate, maxDate) || other.maxDate == maxDate)&&(identical(other.onChanged, onChanged) || other.onChanged == onChanged));
}


@override
int get hashCode => Object.hash(runtimeType,disabled,fieldConfig,value,format,minDate,maxDate,onChanged);

@override
String toString() {
  return 'CustomDatePickerConfig(disabled: $disabled, fieldConfig: $fieldConfig, value: $value, format: $format, minDate: $minDate, maxDate: $maxDate, onChanged: $onChanged)';
}


}

/// @nodoc
abstract mixin class $CustomDatePickerConfigCopyWith<$Res>  {
  factory $CustomDatePickerConfigCopyWith(CustomDatePickerConfig value, $Res Function(CustomDatePickerConfig) _then) = _$CustomDatePickerConfigCopyWithImpl;
@useResult
$Res call({
 bool disabled, CustomInputConfig? fieldConfig, DateTime? value, String? format, DateTime? minDate, DateTime? maxDate, void Function(DateTime?)? onChanged
});


$CustomInputConfigCopyWith<$Res>? get fieldConfig;

}
/// @nodoc
class _$CustomDatePickerConfigCopyWithImpl<$Res>
    implements $CustomDatePickerConfigCopyWith<$Res> {
  _$CustomDatePickerConfigCopyWithImpl(this._self, this._then);

  final CustomDatePickerConfig _self;
  final $Res Function(CustomDatePickerConfig) _then;

/// Create a copy of CustomDatePickerConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? disabled = null,Object? fieldConfig = freezed,Object? value = freezed,Object? format = freezed,Object? minDate = freezed,Object? maxDate = freezed,Object? onChanged = freezed,}) {
  return _then(_self.copyWith(
disabled: null == disabled ? _self.disabled : disabled // ignore: cast_nullable_to_non_nullable
as bool,fieldConfig: freezed == fieldConfig ? _self.fieldConfig : fieldConfig // ignore: cast_nullable_to_non_nullable
as CustomInputConfig?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as DateTime?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,minDate: freezed == minDate ? _self.minDate : minDate // ignore: cast_nullable_to_non_nullable
as DateTime?,maxDate: freezed == maxDate ? _self.maxDate : maxDate // ignore: cast_nullable_to_non_nullable
as DateTime?,onChanged: freezed == onChanged ? _self.onChanged : onChanged // ignore: cast_nullable_to_non_nullable
as void Function(DateTime?)?,
  ));
}
/// Create a copy of CustomDatePickerConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomInputConfigCopyWith<$Res>? get fieldConfig {
    if (_self.fieldConfig == null) {
    return null;
  }

  return $CustomInputConfigCopyWith<$Res>(_self.fieldConfig!, (value) {
    return _then(_self.copyWith(fieldConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomDatePickerConfig].
extension CustomDatePickerConfigPatterns on CustomDatePickerConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomDatePickerConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomDatePickerConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomDatePickerConfig value)  $default,){
final _that = this;
switch (_that) {
case _CustomDatePickerConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomDatePickerConfig value)?  $default,){
final _that = this;
switch (_that) {
case _CustomDatePickerConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool disabled,  CustomInputConfig? fieldConfig,  DateTime? value,  String? format,  DateTime? minDate,  DateTime? maxDate,  void Function(DateTime?)? onChanged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomDatePickerConfig() when $default != null:
return $default(_that.disabled,_that.fieldConfig,_that.value,_that.format,_that.minDate,_that.maxDate,_that.onChanged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool disabled,  CustomInputConfig? fieldConfig,  DateTime? value,  String? format,  DateTime? minDate,  DateTime? maxDate,  void Function(DateTime?)? onChanged)  $default,) {final _that = this;
switch (_that) {
case _CustomDatePickerConfig():
return $default(_that.disabled,_that.fieldConfig,_that.value,_that.format,_that.minDate,_that.maxDate,_that.onChanged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool disabled,  CustomInputConfig? fieldConfig,  DateTime? value,  String? format,  DateTime? minDate,  DateTime? maxDate,  void Function(DateTime?)? onChanged)?  $default,) {final _that = this;
switch (_that) {
case _CustomDatePickerConfig() when $default != null:
return $default(_that.disabled,_that.fieldConfig,_that.value,_that.format,_that.minDate,_that.maxDate,_that.onChanged);case _:
  return null;

}
}

}

/// @nodoc


class _CustomDatePickerConfig implements CustomDatePickerConfig {
  const _CustomDatePickerConfig({this.disabled = false, this.fieldConfig, this.value, this.format, this.minDate, this.maxDate, this.onChanged});
  

@override@JsonKey() final  bool disabled;
@override final  CustomInputConfig? fieldConfig;
@override final  DateTime? value;
@override final  String? format;
@override final  DateTime? minDate;
@override final  DateTime? maxDate;
@override final  void Function(DateTime?)? onChanged;

/// Create a copy of CustomDatePickerConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomDatePickerConfigCopyWith<_CustomDatePickerConfig> get copyWith => __$CustomDatePickerConfigCopyWithImpl<_CustomDatePickerConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomDatePickerConfig&&(identical(other.disabled, disabled) || other.disabled == disabled)&&(identical(other.fieldConfig, fieldConfig) || other.fieldConfig == fieldConfig)&&(identical(other.value, value) || other.value == value)&&(identical(other.format, format) || other.format == format)&&(identical(other.minDate, minDate) || other.minDate == minDate)&&(identical(other.maxDate, maxDate) || other.maxDate == maxDate)&&(identical(other.onChanged, onChanged) || other.onChanged == onChanged));
}


@override
int get hashCode => Object.hash(runtimeType,disabled,fieldConfig,value,format,minDate,maxDate,onChanged);

@override
String toString() {
  return 'CustomDatePickerConfig(disabled: $disabled, fieldConfig: $fieldConfig, value: $value, format: $format, minDate: $minDate, maxDate: $maxDate, onChanged: $onChanged)';
}


}

/// @nodoc
abstract mixin class _$CustomDatePickerConfigCopyWith<$Res> implements $CustomDatePickerConfigCopyWith<$Res> {
  factory _$CustomDatePickerConfigCopyWith(_CustomDatePickerConfig value, $Res Function(_CustomDatePickerConfig) _then) = __$CustomDatePickerConfigCopyWithImpl;
@override @useResult
$Res call({
 bool disabled, CustomInputConfig? fieldConfig, DateTime? value, String? format, DateTime? minDate, DateTime? maxDate, void Function(DateTime?)? onChanged
});


@override $CustomInputConfigCopyWith<$Res>? get fieldConfig;

}
/// @nodoc
class __$CustomDatePickerConfigCopyWithImpl<$Res>
    implements _$CustomDatePickerConfigCopyWith<$Res> {
  __$CustomDatePickerConfigCopyWithImpl(this._self, this._then);

  final _CustomDatePickerConfig _self;
  final $Res Function(_CustomDatePickerConfig) _then;

/// Create a copy of CustomDatePickerConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? disabled = null,Object? fieldConfig = freezed,Object? value = freezed,Object? format = freezed,Object? minDate = freezed,Object? maxDate = freezed,Object? onChanged = freezed,}) {
  return _then(_CustomDatePickerConfig(
disabled: null == disabled ? _self.disabled : disabled // ignore: cast_nullable_to_non_nullable
as bool,fieldConfig: freezed == fieldConfig ? _self.fieldConfig : fieldConfig // ignore: cast_nullable_to_non_nullable
as CustomInputConfig?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as DateTime?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,minDate: freezed == minDate ? _self.minDate : minDate // ignore: cast_nullable_to_non_nullable
as DateTime?,maxDate: freezed == maxDate ? _self.maxDate : maxDate // ignore: cast_nullable_to_non_nullable
as DateTime?,onChanged: freezed == onChanged ? _self.onChanged : onChanged // ignore: cast_nullable_to_non_nullable
as void Function(DateTime?)?,
  ));
}

/// Create a copy of CustomDatePickerConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomInputConfigCopyWith<$Res>? get fieldConfig {
    if (_self.fieldConfig == null) {
    return null;
  }

  return $CustomInputConfigCopyWith<$Res>(_self.fieldConfig!, (value) {
    return _then(_self.copyWith(fieldConfig: value));
  });
}
}

// dart format on
