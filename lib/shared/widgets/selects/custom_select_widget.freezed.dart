// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'custom_select_widget.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomSelectConfig<T> {

 String? get labelText; List<DropdownMenuItem<T>> get items; CustomSelectSize get size; bool get hideBorder; bool get floatingLabel; bool get isDense; bool get isExpanded; bool get loading; Widget? get prefixIcon; Widget? get suffixIcon; String? get hintText; String? get errorText; TextEditingController? get controller; FocusNode? get focusNode; bool? get autofocus; AutovalidateMode? get autovalidateMode; TextInputType? get keyboardType; Border? get border; BorderRadius? get borderRadius; Color? get backgroundColor; ValueChanged<T?>? get onChanged; T? get value; List<Widget> Function(BuildContext)? get selectedItemBuilder;
/// Create a copy of CustomSelectConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomSelectConfigCopyWith<T, CustomSelectConfig<T>> get copyWith => _$CustomSelectConfigCopyWithImpl<T, CustomSelectConfig<T>>(this as CustomSelectConfig<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomSelectConfig<T>&&(identical(other.labelText, labelText) || other.labelText == labelText)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.size, size) || other.size == size)&&(identical(other.hideBorder, hideBorder) || other.hideBorder == hideBorder)&&(identical(other.floatingLabel, floatingLabel) || other.floatingLabel == floatingLabel)&&(identical(other.isDense, isDense) || other.isDense == isDense)&&(identical(other.isExpanded, isExpanded) || other.isExpanded == isExpanded)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.prefixIcon, prefixIcon) || other.prefixIcon == prefixIcon)&&(identical(other.suffixIcon, suffixIcon) || other.suffixIcon == suffixIcon)&&(identical(other.hintText, hintText) || other.hintText == hintText)&&(identical(other.errorText, errorText) || other.errorText == errorText)&&(identical(other.controller, controller) || other.controller == controller)&&(identical(other.focusNode, focusNode) || other.focusNode == focusNode)&&(identical(other.autofocus, autofocus) || other.autofocus == autofocus)&&(identical(other.autovalidateMode, autovalidateMode) || other.autovalidateMode == autovalidateMode)&&(identical(other.keyboardType, keyboardType) || other.keyboardType == keyboardType)&&(identical(other.border, border) || other.border == border)&&(identical(other.borderRadius, borderRadius) || other.borderRadius == borderRadius)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.onChanged, onChanged) || other.onChanged == onChanged)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.selectedItemBuilder, selectedItemBuilder) || other.selectedItemBuilder == selectedItemBuilder));
}


@override
int get hashCode => Object.hashAll([runtimeType,labelText,const DeepCollectionEquality().hash(items),size,hideBorder,floatingLabel,isDense,isExpanded,loading,prefixIcon,suffixIcon,hintText,errorText,controller,focusNode,autofocus,autovalidateMode,keyboardType,border,borderRadius,backgroundColor,onChanged,const DeepCollectionEquality().hash(value),selectedItemBuilder]);

@override
String toString() {
  return 'CustomSelectConfig<$T>(labelText: $labelText, items: $items, size: $size, hideBorder: $hideBorder, floatingLabel: $floatingLabel, isDense: $isDense, isExpanded: $isExpanded, loading: $loading, prefixIcon: $prefixIcon, suffixIcon: $suffixIcon, hintText: $hintText, errorText: $errorText, controller: $controller, focusNode: $focusNode, autofocus: $autofocus, autovalidateMode: $autovalidateMode, keyboardType: $keyboardType, border: $border, borderRadius: $borderRadius, backgroundColor: $backgroundColor, onChanged: $onChanged, value: $value, selectedItemBuilder: $selectedItemBuilder)';
}


}

/// @nodoc
abstract mixin class $CustomSelectConfigCopyWith<T,$Res>  {
  factory $CustomSelectConfigCopyWith(CustomSelectConfig<T> value, $Res Function(CustomSelectConfig<T>) _then) = _$CustomSelectConfigCopyWithImpl;
@useResult
$Res call({
 String? labelText, List<DropdownMenuItem<T>> items, CustomSelectSize size, bool hideBorder, bool floatingLabel, bool isDense, bool isExpanded, bool loading, Widget? prefixIcon, Widget? suffixIcon, String? hintText, String? errorText, TextEditingController? controller, FocusNode? focusNode, bool? autofocus, AutovalidateMode? autovalidateMode, TextInputType? keyboardType, Border? border, BorderRadius? borderRadius, Color? backgroundColor, ValueChanged<T?>? onChanged, T? value, List<Widget> Function(BuildContext)? selectedItemBuilder
});




}
/// @nodoc
class _$CustomSelectConfigCopyWithImpl<T,$Res>
    implements $CustomSelectConfigCopyWith<T, $Res> {
  _$CustomSelectConfigCopyWithImpl(this._self, this._then);

  final CustomSelectConfig<T> _self;
  final $Res Function(CustomSelectConfig<T>) _then;

/// Create a copy of CustomSelectConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? labelText = freezed,Object? items = null,Object? size = null,Object? hideBorder = null,Object? floatingLabel = null,Object? isDense = null,Object? isExpanded = null,Object? loading = null,Object? prefixIcon = freezed,Object? suffixIcon = freezed,Object? hintText = freezed,Object? errorText = freezed,Object? controller = freezed,Object? focusNode = freezed,Object? autofocus = freezed,Object? autovalidateMode = freezed,Object? keyboardType = freezed,Object? border = freezed,Object? borderRadius = freezed,Object? backgroundColor = freezed,Object? onChanged = freezed,Object? value = freezed,Object? selectedItemBuilder = freezed,}) {
  return _then(_self.copyWith(
labelText: freezed == labelText ? _self.labelText : labelText // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<DropdownMenuItem<T>>,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as CustomSelectSize,hideBorder: null == hideBorder ? _self.hideBorder : hideBorder // ignore: cast_nullable_to_non_nullable
as bool,floatingLabel: null == floatingLabel ? _self.floatingLabel : floatingLabel // ignore: cast_nullable_to_non_nullable
as bool,isDense: null == isDense ? _self.isDense : isDense // ignore: cast_nullable_to_non_nullable
as bool,isExpanded: null == isExpanded ? _self.isExpanded : isExpanded // ignore: cast_nullable_to_non_nullable
as bool,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,prefixIcon: freezed == prefixIcon ? _self.prefixIcon : prefixIcon // ignore: cast_nullable_to_non_nullable
as Widget?,suffixIcon: freezed == suffixIcon ? _self.suffixIcon : suffixIcon // ignore: cast_nullable_to_non_nullable
as Widget?,hintText: freezed == hintText ? _self.hintText : hintText // ignore: cast_nullable_to_non_nullable
as String?,errorText: freezed == errorText ? _self.errorText : errorText // ignore: cast_nullable_to_non_nullable
as String?,controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
as TextEditingController?,focusNode: freezed == focusNode ? _self.focusNode : focusNode // ignore: cast_nullable_to_non_nullable
as FocusNode?,autofocus: freezed == autofocus ? _self.autofocus : autofocus // ignore: cast_nullable_to_non_nullable
as bool?,autovalidateMode: freezed == autovalidateMode ? _self.autovalidateMode : autovalidateMode // ignore: cast_nullable_to_non_nullable
as AutovalidateMode?,keyboardType: freezed == keyboardType ? _self.keyboardType : keyboardType // ignore: cast_nullable_to_non_nullable
as TextInputType?,border: freezed == border ? _self.border : border // ignore: cast_nullable_to_non_nullable
as Border?,borderRadius: freezed == borderRadius ? _self.borderRadius : borderRadius // ignore: cast_nullable_to_non_nullable
as BorderRadius?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as Color?,onChanged: freezed == onChanged ? _self.onChanged : onChanged // ignore: cast_nullable_to_non_nullable
as ValueChanged<T?>?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T?,selectedItemBuilder: freezed == selectedItemBuilder ? _self.selectedItemBuilder : selectedItemBuilder // ignore: cast_nullable_to_non_nullable
as List<Widget> Function(BuildContext)?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomSelectConfig].
extension CustomSelectConfigPatterns<T> on CustomSelectConfig<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomSelectConfig<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomSelectConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomSelectConfig<T> value)  $default,){
final _that = this;
switch (_that) {
case _CustomSelectConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomSelectConfig<T> value)?  $default,){
final _that = this;
switch (_that) {
case _CustomSelectConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? labelText,  List<DropdownMenuItem<T>> items,  CustomSelectSize size,  bool hideBorder,  bool floatingLabel,  bool isDense,  bool isExpanded,  bool loading,  Widget? prefixIcon,  Widget? suffixIcon,  String? hintText,  String? errorText,  TextEditingController? controller,  FocusNode? focusNode,  bool? autofocus,  AutovalidateMode? autovalidateMode,  TextInputType? keyboardType,  Border? border,  BorderRadius? borderRadius,  Color? backgroundColor,  ValueChanged<T?>? onChanged,  T? value,  List<Widget> Function(BuildContext)? selectedItemBuilder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomSelectConfig() when $default != null:
return $default(_that.labelText,_that.items,_that.size,_that.hideBorder,_that.floatingLabel,_that.isDense,_that.isExpanded,_that.loading,_that.prefixIcon,_that.suffixIcon,_that.hintText,_that.errorText,_that.controller,_that.focusNode,_that.autofocus,_that.autovalidateMode,_that.keyboardType,_that.border,_that.borderRadius,_that.backgroundColor,_that.onChanged,_that.value,_that.selectedItemBuilder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? labelText,  List<DropdownMenuItem<T>> items,  CustomSelectSize size,  bool hideBorder,  bool floatingLabel,  bool isDense,  bool isExpanded,  bool loading,  Widget? prefixIcon,  Widget? suffixIcon,  String? hintText,  String? errorText,  TextEditingController? controller,  FocusNode? focusNode,  bool? autofocus,  AutovalidateMode? autovalidateMode,  TextInputType? keyboardType,  Border? border,  BorderRadius? borderRadius,  Color? backgroundColor,  ValueChanged<T?>? onChanged,  T? value,  List<Widget> Function(BuildContext)? selectedItemBuilder)  $default,) {final _that = this;
switch (_that) {
case _CustomSelectConfig():
return $default(_that.labelText,_that.items,_that.size,_that.hideBorder,_that.floatingLabel,_that.isDense,_that.isExpanded,_that.loading,_that.prefixIcon,_that.suffixIcon,_that.hintText,_that.errorText,_that.controller,_that.focusNode,_that.autofocus,_that.autovalidateMode,_that.keyboardType,_that.border,_that.borderRadius,_that.backgroundColor,_that.onChanged,_that.value,_that.selectedItemBuilder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? labelText,  List<DropdownMenuItem<T>> items,  CustomSelectSize size,  bool hideBorder,  bool floatingLabel,  bool isDense,  bool isExpanded,  bool loading,  Widget? prefixIcon,  Widget? suffixIcon,  String? hintText,  String? errorText,  TextEditingController? controller,  FocusNode? focusNode,  bool? autofocus,  AutovalidateMode? autovalidateMode,  TextInputType? keyboardType,  Border? border,  BorderRadius? borderRadius,  Color? backgroundColor,  ValueChanged<T?>? onChanged,  T? value,  List<Widget> Function(BuildContext)? selectedItemBuilder)?  $default,) {final _that = this;
switch (_that) {
case _CustomSelectConfig() when $default != null:
return $default(_that.labelText,_that.items,_that.size,_that.hideBorder,_that.floatingLabel,_that.isDense,_that.isExpanded,_that.loading,_that.prefixIcon,_that.suffixIcon,_that.hintText,_that.errorText,_that.controller,_that.focusNode,_that.autofocus,_that.autovalidateMode,_that.keyboardType,_that.border,_that.borderRadius,_that.backgroundColor,_that.onChanged,_that.value,_that.selectedItemBuilder);case _:
  return null;

}
}

}

/// @nodoc


class _CustomSelectConfig<T> implements CustomSelectConfig<T> {
  const _CustomSelectConfig({this.labelText, final  List<DropdownMenuItem<T>> items = const [], this.size = CustomSelectSize.medium, this.hideBorder = false, this.floatingLabel = true, this.isDense = true, this.isExpanded = false, this.loading = false, this.prefixIcon, this.suffixIcon, this.hintText, this.errorText, this.controller, this.focusNode, this.autofocus, this.autovalidateMode, this.keyboardType, this.border, this.borderRadius, this.backgroundColor, this.onChanged, this.value, this.selectedItemBuilder}): _items = items;
  

@override final  String? labelText;
 final  List<DropdownMenuItem<T>> _items;
@override@JsonKey() List<DropdownMenuItem<T>> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  CustomSelectSize size;
@override@JsonKey() final  bool hideBorder;
@override@JsonKey() final  bool floatingLabel;
@override@JsonKey() final  bool isDense;
@override@JsonKey() final  bool isExpanded;
@override@JsonKey() final  bool loading;
@override final  Widget? prefixIcon;
@override final  Widget? suffixIcon;
@override final  String? hintText;
@override final  String? errorText;
@override final  TextEditingController? controller;
@override final  FocusNode? focusNode;
@override final  bool? autofocus;
@override final  AutovalidateMode? autovalidateMode;
@override final  TextInputType? keyboardType;
@override final  Border? border;
@override final  BorderRadius? borderRadius;
@override final  Color? backgroundColor;
@override final  ValueChanged<T?>? onChanged;
@override final  T? value;
@override final  List<Widget> Function(BuildContext)? selectedItemBuilder;

/// Create a copy of CustomSelectConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomSelectConfigCopyWith<T, _CustomSelectConfig<T>> get copyWith => __$CustomSelectConfigCopyWithImpl<T, _CustomSelectConfig<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomSelectConfig<T>&&(identical(other.labelText, labelText) || other.labelText == labelText)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.size, size) || other.size == size)&&(identical(other.hideBorder, hideBorder) || other.hideBorder == hideBorder)&&(identical(other.floatingLabel, floatingLabel) || other.floatingLabel == floatingLabel)&&(identical(other.isDense, isDense) || other.isDense == isDense)&&(identical(other.isExpanded, isExpanded) || other.isExpanded == isExpanded)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.prefixIcon, prefixIcon) || other.prefixIcon == prefixIcon)&&(identical(other.suffixIcon, suffixIcon) || other.suffixIcon == suffixIcon)&&(identical(other.hintText, hintText) || other.hintText == hintText)&&(identical(other.errorText, errorText) || other.errorText == errorText)&&(identical(other.controller, controller) || other.controller == controller)&&(identical(other.focusNode, focusNode) || other.focusNode == focusNode)&&(identical(other.autofocus, autofocus) || other.autofocus == autofocus)&&(identical(other.autovalidateMode, autovalidateMode) || other.autovalidateMode == autovalidateMode)&&(identical(other.keyboardType, keyboardType) || other.keyboardType == keyboardType)&&(identical(other.border, border) || other.border == border)&&(identical(other.borderRadius, borderRadius) || other.borderRadius == borderRadius)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.onChanged, onChanged) || other.onChanged == onChanged)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.selectedItemBuilder, selectedItemBuilder) || other.selectedItemBuilder == selectedItemBuilder));
}


@override
int get hashCode => Object.hashAll([runtimeType,labelText,const DeepCollectionEquality().hash(_items),size,hideBorder,floatingLabel,isDense,isExpanded,loading,prefixIcon,suffixIcon,hintText,errorText,controller,focusNode,autofocus,autovalidateMode,keyboardType,border,borderRadius,backgroundColor,onChanged,const DeepCollectionEquality().hash(value),selectedItemBuilder]);

@override
String toString() {
  return 'CustomSelectConfig<$T>(labelText: $labelText, items: $items, size: $size, hideBorder: $hideBorder, floatingLabel: $floatingLabel, isDense: $isDense, isExpanded: $isExpanded, loading: $loading, prefixIcon: $prefixIcon, suffixIcon: $suffixIcon, hintText: $hintText, errorText: $errorText, controller: $controller, focusNode: $focusNode, autofocus: $autofocus, autovalidateMode: $autovalidateMode, keyboardType: $keyboardType, border: $border, borderRadius: $borderRadius, backgroundColor: $backgroundColor, onChanged: $onChanged, value: $value, selectedItemBuilder: $selectedItemBuilder)';
}


}

/// @nodoc
abstract mixin class _$CustomSelectConfigCopyWith<T,$Res> implements $CustomSelectConfigCopyWith<T, $Res> {
  factory _$CustomSelectConfigCopyWith(_CustomSelectConfig<T> value, $Res Function(_CustomSelectConfig<T>) _then) = __$CustomSelectConfigCopyWithImpl;
@override @useResult
$Res call({
 String? labelText, List<DropdownMenuItem<T>> items, CustomSelectSize size, bool hideBorder, bool floatingLabel, bool isDense, bool isExpanded, bool loading, Widget? prefixIcon, Widget? suffixIcon, String? hintText, String? errorText, TextEditingController? controller, FocusNode? focusNode, bool? autofocus, AutovalidateMode? autovalidateMode, TextInputType? keyboardType, Border? border, BorderRadius? borderRadius, Color? backgroundColor, ValueChanged<T?>? onChanged, T? value, List<Widget> Function(BuildContext)? selectedItemBuilder
});




}
/// @nodoc
class __$CustomSelectConfigCopyWithImpl<T,$Res>
    implements _$CustomSelectConfigCopyWith<T, $Res> {
  __$CustomSelectConfigCopyWithImpl(this._self, this._then);

  final _CustomSelectConfig<T> _self;
  final $Res Function(_CustomSelectConfig<T>) _then;

/// Create a copy of CustomSelectConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? labelText = freezed,Object? items = null,Object? size = null,Object? hideBorder = null,Object? floatingLabel = null,Object? isDense = null,Object? isExpanded = null,Object? loading = null,Object? prefixIcon = freezed,Object? suffixIcon = freezed,Object? hintText = freezed,Object? errorText = freezed,Object? controller = freezed,Object? focusNode = freezed,Object? autofocus = freezed,Object? autovalidateMode = freezed,Object? keyboardType = freezed,Object? border = freezed,Object? borderRadius = freezed,Object? backgroundColor = freezed,Object? onChanged = freezed,Object? value = freezed,Object? selectedItemBuilder = freezed,}) {
  return _then(_CustomSelectConfig<T>(
labelText: freezed == labelText ? _self.labelText : labelText // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<DropdownMenuItem<T>>,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as CustomSelectSize,hideBorder: null == hideBorder ? _self.hideBorder : hideBorder // ignore: cast_nullable_to_non_nullable
as bool,floatingLabel: null == floatingLabel ? _self.floatingLabel : floatingLabel // ignore: cast_nullable_to_non_nullable
as bool,isDense: null == isDense ? _self.isDense : isDense // ignore: cast_nullable_to_non_nullable
as bool,isExpanded: null == isExpanded ? _self.isExpanded : isExpanded // ignore: cast_nullable_to_non_nullable
as bool,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,prefixIcon: freezed == prefixIcon ? _self.prefixIcon : prefixIcon // ignore: cast_nullable_to_non_nullable
as Widget?,suffixIcon: freezed == suffixIcon ? _self.suffixIcon : suffixIcon // ignore: cast_nullable_to_non_nullable
as Widget?,hintText: freezed == hintText ? _self.hintText : hintText // ignore: cast_nullable_to_non_nullable
as String?,errorText: freezed == errorText ? _self.errorText : errorText // ignore: cast_nullable_to_non_nullable
as String?,controller: freezed == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
as TextEditingController?,focusNode: freezed == focusNode ? _self.focusNode : focusNode // ignore: cast_nullable_to_non_nullable
as FocusNode?,autofocus: freezed == autofocus ? _self.autofocus : autofocus // ignore: cast_nullable_to_non_nullable
as bool?,autovalidateMode: freezed == autovalidateMode ? _self.autovalidateMode : autovalidateMode // ignore: cast_nullable_to_non_nullable
as AutovalidateMode?,keyboardType: freezed == keyboardType ? _self.keyboardType : keyboardType // ignore: cast_nullable_to_non_nullable
as TextInputType?,border: freezed == border ? _self.border : border // ignore: cast_nullable_to_non_nullable
as Border?,borderRadius: freezed == borderRadius ? _self.borderRadius : borderRadius // ignore: cast_nullable_to_non_nullable
as BorderRadius?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as Color?,onChanged: freezed == onChanged ? _self.onChanged : onChanged // ignore: cast_nullable_to_non_nullable
as ValueChanged<T?>?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T?,selectedItemBuilder: freezed == selectedItemBuilder ? _self.selectedItemBuilder : selectedItemBuilder // ignore: cast_nullable_to_non_nullable
as List<Widget> Function(BuildContext)?,
  ));
}


}

// dart format on
