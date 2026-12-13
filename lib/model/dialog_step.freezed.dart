// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dialog_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DialogStep {

 String get title; String get text; String? get yes; String? get no; String? get close; int? get dodge;
/// Create a copy of DialogStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DialogStepCopyWith<DialogStep> get copyWith => _$DialogStepCopyWithImpl<DialogStep>(this as DialogStep, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DialogStep&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&(identical(other.yes, yes) || other.yes == yes)&&(identical(other.no, no) || other.no == no)&&(identical(other.close, close) || other.close == close)&&(identical(other.dodge, dodge) || other.dodge == dodge));
}


@override
int get hashCode => Object.hash(runtimeType,title,text,yes,no,close,dodge);

@override
String toString() {
  return 'DialogStep(title: $title, text: $text, yes: $yes, no: $no, close: $close, dodge: $dodge)';
}


}

/// @nodoc
abstract mixin class $DialogStepCopyWith<$Res>  {
  factory $DialogStepCopyWith(DialogStep value, $Res Function(DialogStep) _then) = _$DialogStepCopyWithImpl;
@useResult
$Res call({
 String title, String text, String? yes, String? no, String? close, int? dodge
});




}
/// @nodoc
class _$DialogStepCopyWithImpl<$Res>
    implements $DialogStepCopyWith<$Res> {
  _$DialogStepCopyWithImpl(this._self, this._then);

  final DialogStep _self;
  final $Res Function(DialogStep) _then;

/// Create a copy of DialogStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? text = null,Object? yes = freezed,Object? no = freezed,Object? close = freezed,Object? dodge = freezed,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,yes: freezed == yes ? _self.yes : yes // ignore: cast_nullable_to_non_nullable
as String?,no: freezed == no ? _self.no : no // ignore: cast_nullable_to_non_nullable
as String?,close: freezed == close ? _self.close : close // ignore: cast_nullable_to_non_nullable
as String?,dodge: freezed == dodge ? _self.dodge : dodge // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DialogStep].
extension DialogStepPatterns on DialogStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DialogStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DialogStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DialogStep value)  $default,){
final _that = this;
switch (_that) {
case _DialogStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DialogStep value)?  $default,){
final _that = this;
switch (_that) {
case _DialogStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String text,  String? yes,  String? no,  String? close,  int? dodge)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DialogStep() when $default != null:
return $default(_that.title,_that.text,_that.yes,_that.no,_that.close,_that.dodge);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String text,  String? yes,  String? no,  String? close,  int? dodge)  $default,) {final _that = this;
switch (_that) {
case _DialogStep():
return $default(_that.title,_that.text,_that.yes,_that.no,_that.close,_that.dodge);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String text,  String? yes,  String? no,  String? close,  int? dodge)?  $default,) {final _that = this;
switch (_that) {
case _DialogStep() when $default != null:
return $default(_that.title,_that.text,_that.yes,_that.no,_that.close,_that.dodge);case _:
  return null;

}
}

}

/// @nodoc


class _DialogStep implements DialogStep {
  const _DialogStep({required this.title, required this.text, this.yes = null, this.no = null, this.close = null, this.dodge = null});
  

@override final  String title;
@override final  String text;
@override@JsonKey() final  String? yes;
@override@JsonKey() final  String? no;
@override@JsonKey() final  String? close;
@override@JsonKey() final  int? dodge;

/// Create a copy of DialogStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DialogStepCopyWith<_DialogStep> get copyWith => __$DialogStepCopyWithImpl<_DialogStep>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DialogStep&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&(identical(other.yes, yes) || other.yes == yes)&&(identical(other.no, no) || other.no == no)&&(identical(other.close, close) || other.close == close)&&(identical(other.dodge, dodge) || other.dodge == dodge));
}


@override
int get hashCode => Object.hash(runtimeType,title,text,yes,no,close,dodge);

@override
String toString() {
  return 'DialogStep(title: $title, text: $text, yes: $yes, no: $no, close: $close, dodge: $dodge)';
}


}

/// @nodoc
abstract mixin class _$DialogStepCopyWith<$Res> implements $DialogStepCopyWith<$Res> {
  factory _$DialogStepCopyWith(_DialogStep value, $Res Function(_DialogStep) _then) = __$DialogStepCopyWithImpl;
@override @useResult
$Res call({
 String title, String text, String? yes, String? no, String? close, int? dodge
});




}
/// @nodoc
class __$DialogStepCopyWithImpl<$Res>
    implements _$DialogStepCopyWith<$Res> {
  __$DialogStepCopyWithImpl(this._self, this._then);

  final _DialogStep _self;
  final $Res Function(_DialogStep) _then;

/// Create a copy of DialogStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? text = null,Object? yes = freezed,Object? no = freezed,Object? close = freezed,Object? dodge = freezed,}) {
  return _then(_DialogStep(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,yes: freezed == yes ? _self.yes : yes // ignore: cast_nullable_to_non_nullable
as String?,no: freezed == no ? _self.no : no // ignore: cast_nullable_to_non_nullable
as String?,close: freezed == close ? _self.close : close // ignore: cast_nullable_to_non_nullable
as String?,dodge: freezed == dodge ? _self.dodge : dodge // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
