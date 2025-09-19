// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'custom_switch_widget.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomSwitchConfig {

 String get labelText; CustomSize get size; bool get showBorder; bool get value; bool get disabled; FocusNode? get focusNode; Border? get border; BorderRadius? get borderRadius; Color? get backgroundColor; void Function(bool)? get onChanged;
/// Create a copy of CustomSwitchConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomSwitchConfigCopyWith<CustomSwitchConfig> get copyWith => _$CustomSwitchConfigCopyWithImpl<CustomSwitchConfig>(this as CustomSwitchConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomSwitchConfig&&(identical(other.labelText, labelText) || other.labelText == labelText)&&(identical(other.size, size) || other.size == size)&&(identical(other.showBorder, showBorder) || other.showBorder == showBorder)&&(identical(other.value, value) || other.value == value)&&(identical(other.disabled, disabled) || other.disabled == disabled)&&(identical(other.focusNode, focusNode) || other.focusNode == focusNode)&&(identical(other.border, border) || other.border == border)&&(identical(other.borderRadius, borderRadius) || other.borderRadius == borderRadius)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.onChanged, onChanged) || other.onChanged == onChanged));
}


@override
int get hashCode => Object.hash(runtimeType,labelText,size,showBorder,value,disabled,focusNode,border,borderRadius,backgroundColor,onChanged);

@override
String toString() {
  return 'CustomSwitchConfig(labelText: $labelText, size: $size, showBorder: $showBorder, value: $value, disabled: $disabled, focusNode: $focusNode, border: $border, borderRadius: $borderRadius, backgroundColor: $backgroundColor, onChanged: $onChanged)';
}


}

/// @nodoc
abstract mixin class $CustomSwitchConfigCopyWith<$Res>  {
  factory $CustomSwitchConfigCopyWith(CustomSwitchConfig value, $Res Function(CustomSwitchConfig) _then) = _$CustomSwitchConfigCopyWithImpl;
@useResult
$Res call({
 String labelText, CustomSize size, bool showBorder, bool value, bool disabled, FocusNode? focusNode, Border? border, BorderRadius? borderRadius, Color? backgroundColor, void Function(bool)? onChanged
});




}
/// @nodoc
class _$CustomSwitchConfigCopyWithImpl<$Res>
    implements $CustomSwitchConfigCopyWith<$Res> {
  _$CustomSwitchConfigCopyWithImpl(this._self, this._then);

  final CustomSwitchConfig _self;
  final $Res Function(CustomSwitchConfig) _then;

/// Create a copy of CustomSwitchConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? labelText = null,Object? size = null,Object? showBorder = null,Object? value = null,Object? disabled = null,Object? focusNode = freezed,Object? border = freezed,Object? borderRadius = freezed,Object? backgroundColor = freezed,Object? onChanged = freezed,}) {
  return _then(_self.copyWith(
labelText: null == labelText ? _self.labelText : labelText // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as CustomSize,showBorder: null == showBorder ? _self.showBorder : showBorder // ignore: cast_nullable_to_non_nullable
as bool,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,disabled: null == disabled ? _self.disabled : disabled // ignore: cast_nullable_to_non_nullable
as bool,focusNode: freezed == focusNode ? _self.focusNode : focusNode // ignore: cast_nullable_to_non_nullable
as FocusNode?,border: freezed == border ? _self.border : border // ignore: cast_nullable_to_non_nullable
as Border?,borderRadius: freezed == borderRadius ? _self.borderRadius : borderRadius // ignore: cast_nullable_to_non_nullable
as BorderRadius?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as Color?,onChanged: freezed == onChanged ? _self.onChanged : onChanged // ignore: cast_nullable_to_non_nullable
as void Function(bool)?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomSwitchConfig].
extension CustomSwitchConfigPatterns on CustomSwitchConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomSwitchConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomSwitchConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomSwitchConfig value)  $default,){
final _that = this;
switch (_that) {
case _CustomSwitchConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomSwitchConfig value)?  $default,){
final _that = this;
switch (_that) {
case _CustomSwitchConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String labelText,  CustomSize size,  bool showBorder,  bool value,  bool disabled,  FocusNode? focusNode,  Border? border,  BorderRadius? borderRadius,  Color? backgroundColor,  void Function(bool)? onChanged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomSwitchConfig() when $default != null:
return $default(_that.labelText,_that.size,_that.showBorder,_that.value,_that.disabled,_that.focusNode,_that.border,_that.borderRadius,_that.backgroundColor,_that.onChanged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String labelText,  CustomSize size,  bool showBorder,  bool value,  bool disabled,  FocusNode? focusNode,  Border? border,  BorderRadius? borderRadius,  Color? backgroundColor,  void Function(bool)? onChanged)  $default,) {final _that = this;
switch (_that) {
case _CustomSwitchConfig():
return $default(_that.labelText,_that.size,_that.showBorder,_that.value,_that.disabled,_that.focusNode,_that.border,_that.borderRadius,_that.backgroundColor,_that.onChanged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String labelText,  CustomSize size,  bool showBorder,  bool value,  bool disabled,  FocusNode? focusNode,  Border? border,  BorderRadius? borderRadius,  Color? backgroundColor,  void Function(bool)? onChanged)?  $default,) {final _that = this;
switch (_that) {
case _CustomSwitchConfig() when $default != null:
return $default(_that.labelText,_that.size,_that.showBorder,_that.value,_that.disabled,_that.focusNode,_that.border,_that.borderRadius,_that.backgroundColor,_that.onChanged);case _:
  return null;

}
}

}

/// @nodoc


class _CustomSwitchConfig implements CustomSwitchConfig {
  const _CustomSwitchConfig({this.labelText = '', this.size = CustomSize.medium, this.showBorder = false, this.value = false, this.disabled = false, this.focusNode, this.border, this.borderRadius, this.backgroundColor, this.onChanged});
  

@override@JsonKey() final  String labelText;
@override@JsonKey() final  CustomSize size;
@override@JsonKey() final  bool showBorder;
@override@JsonKey() final  bool value;
@override@JsonKey() final  bool disabled;
@override final  FocusNode? focusNode;
@override final  Border? border;
@override final  BorderRadius? borderRadius;
@override final  Color? backgroundColor;
@override final  void Function(bool)? onChanged;

/// Create a copy of CustomSwitchConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomSwitchConfigCopyWith<_CustomSwitchConfig> get copyWith => __$CustomSwitchConfigCopyWithImpl<_CustomSwitchConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomSwitchConfig&&(identical(other.labelText, labelText) || other.labelText == labelText)&&(identical(other.size, size) || other.size == size)&&(identical(other.showBorder, showBorder) || other.showBorder == showBorder)&&(identical(other.value, value) || other.value == value)&&(identical(other.disabled, disabled) || other.disabled == disabled)&&(identical(other.focusNode, focusNode) || other.focusNode == focusNode)&&(identical(other.border, border) || other.border == border)&&(identical(other.borderRadius, borderRadius) || other.borderRadius == borderRadius)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.onChanged, onChanged) || other.onChanged == onChanged));
}


@override
int get hashCode => Object.hash(runtimeType,labelText,size,showBorder,value,disabled,focusNode,border,borderRadius,backgroundColor,onChanged);

@override
String toString() {
  return 'CustomSwitchConfig(labelText: $labelText, size: $size, showBorder: $showBorder, value: $value, disabled: $disabled, focusNode: $focusNode, border: $border, borderRadius: $borderRadius, backgroundColor: $backgroundColor, onChanged: $onChanged)';
}


}

/// @nodoc
abstract mixin class _$CustomSwitchConfigCopyWith<$Res> implements $CustomSwitchConfigCopyWith<$Res> {
  factory _$CustomSwitchConfigCopyWith(_CustomSwitchConfig value, $Res Function(_CustomSwitchConfig) _then) = __$CustomSwitchConfigCopyWithImpl;
@override @useResult
$Res call({
 String labelText, CustomSize size, bool showBorder, bool value, bool disabled, FocusNode? focusNode, Border? border, BorderRadius? borderRadius, Color? backgroundColor, void Function(bool)? onChanged
});




}
/// @nodoc
class __$CustomSwitchConfigCopyWithImpl<$Res>
    implements _$CustomSwitchConfigCopyWith<$Res> {
  __$CustomSwitchConfigCopyWithImpl(this._self, this._then);

  final _CustomSwitchConfig _self;
  final $Res Function(_CustomSwitchConfig) _then;

/// Create a copy of CustomSwitchConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? labelText = null,Object? size = null,Object? showBorder = null,Object? value = null,Object? disabled = null,Object? focusNode = freezed,Object? border = freezed,Object? borderRadius = freezed,Object? backgroundColor = freezed,Object? onChanged = freezed,}) {
  return _then(_CustomSwitchConfig(
labelText: null == labelText ? _self.labelText : labelText // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as CustomSize,showBorder: null == showBorder ? _self.showBorder : showBorder // ignore: cast_nullable_to_non_nullable
as bool,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,disabled: null == disabled ? _self.disabled : disabled // ignore: cast_nullable_to_non_nullable
as bool,focusNode: freezed == focusNode ? _self.focusNode : focusNode // ignore: cast_nullable_to_non_nullable
as FocusNode?,border: freezed == border ? _self.border : border // ignore: cast_nullable_to_non_nullable
as Border?,borderRadius: freezed == borderRadius ? _self.borderRadius : borderRadius // ignore: cast_nullable_to_non_nullable
as BorderRadius?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as Color?,onChanged: freezed == onChanged ? _self.onChanged : onChanged // ignore: cast_nullable_to_non_nullable
as void Function(bool)?,
  ));
}


}

// dart format on
