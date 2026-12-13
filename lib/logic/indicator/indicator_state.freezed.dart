// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indicator_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IndicatorState {

 bool get isOpen; bool get isHiringOpen; int get step; bool get isMuted; String? get dodgerStyle;
/// Create a copy of IndicatorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IndicatorStateCopyWith<IndicatorState> get copyWith => _$IndicatorStateCopyWithImpl<IndicatorState>(this as IndicatorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IndicatorState&&(identical(other.isOpen, isOpen) || other.isOpen == isOpen)&&(identical(other.isHiringOpen, isHiringOpen) || other.isHiringOpen == isHiringOpen)&&(identical(other.step, step) || other.step == step)&&(identical(other.isMuted, isMuted) || other.isMuted == isMuted)&&(identical(other.dodgerStyle, dodgerStyle) || other.dodgerStyle == dodgerStyle));
}


@override
int get hashCode => Object.hash(runtimeType,isOpen,isHiringOpen,step,isMuted,dodgerStyle);

@override
String toString() {
  return 'IndicatorState(isOpen: $isOpen, isHiringOpen: $isHiringOpen, step: $step, isMuted: $isMuted, dodgerStyle: $dodgerStyle)';
}


}

/// @nodoc
abstract mixin class $IndicatorStateCopyWith<$Res>  {
  factory $IndicatorStateCopyWith(IndicatorState value, $Res Function(IndicatorState) _then) = _$IndicatorStateCopyWithImpl;
@useResult
$Res call({
 bool isOpen, bool isHiringOpen, int step, bool isMuted, String? dodgerStyle
});




}
/// @nodoc
class _$IndicatorStateCopyWithImpl<$Res>
    implements $IndicatorStateCopyWith<$Res> {
  _$IndicatorStateCopyWithImpl(this._self, this._then);

  final IndicatorState _self;
  final $Res Function(IndicatorState) _then;

/// Create a copy of IndicatorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isOpen = null,Object? isHiringOpen = null,Object? step = null,Object? isMuted = null,Object? dodgerStyle = freezed,}) {
  return _then(_self.copyWith(
isOpen: null == isOpen ? _self.isOpen : isOpen // ignore: cast_nullable_to_non_nullable
as bool,isHiringOpen: null == isHiringOpen ? _self.isHiringOpen : isHiringOpen // ignore: cast_nullable_to_non_nullable
as bool,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,isMuted: null == isMuted ? _self.isMuted : isMuted // ignore: cast_nullable_to_non_nullable
as bool,dodgerStyle: freezed == dodgerStyle ? _self.dodgerStyle : dodgerStyle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IndicatorState].
extension IndicatorStatePatterns on IndicatorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IndicatorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IndicatorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IndicatorState value)  $default,){
final _that = this;
switch (_that) {
case _IndicatorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IndicatorState value)?  $default,){
final _that = this;
switch (_that) {
case _IndicatorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isOpen,  bool isHiringOpen,  int step,  bool isMuted,  String? dodgerStyle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IndicatorState() when $default != null:
return $default(_that.isOpen,_that.isHiringOpen,_that.step,_that.isMuted,_that.dodgerStyle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isOpen,  bool isHiringOpen,  int step,  bool isMuted,  String? dodgerStyle)  $default,) {final _that = this;
switch (_that) {
case _IndicatorState():
return $default(_that.isOpen,_that.isHiringOpen,_that.step,_that.isMuted,_that.dodgerStyle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isOpen,  bool isHiringOpen,  int step,  bool isMuted,  String? dodgerStyle)?  $default,) {final _that = this;
switch (_that) {
case _IndicatorState() when $default != null:
return $default(_that.isOpen,_that.isHiringOpen,_that.step,_that.isMuted,_that.dodgerStyle);case _:
  return null;

}
}

}

/// @nodoc


class _IndicatorState extends IndicatorState {
  const _IndicatorState({this.isOpen = false, this.isHiringOpen = false, this.step = 0, this.isMuted = false, this.dodgerStyle}): super._();
  

@override@JsonKey() final  bool isOpen;
@override@JsonKey() final  bool isHiringOpen;
@override@JsonKey() final  int step;
@override@JsonKey() final  bool isMuted;
@override final  String? dodgerStyle;

/// Create a copy of IndicatorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IndicatorStateCopyWith<_IndicatorState> get copyWith => __$IndicatorStateCopyWithImpl<_IndicatorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IndicatorState&&(identical(other.isOpen, isOpen) || other.isOpen == isOpen)&&(identical(other.isHiringOpen, isHiringOpen) || other.isHiringOpen == isHiringOpen)&&(identical(other.step, step) || other.step == step)&&(identical(other.isMuted, isMuted) || other.isMuted == isMuted)&&(identical(other.dodgerStyle, dodgerStyle) || other.dodgerStyle == dodgerStyle));
}


@override
int get hashCode => Object.hash(runtimeType,isOpen,isHiringOpen,step,isMuted,dodgerStyle);

@override
String toString() {
  return 'IndicatorState(isOpen: $isOpen, isHiringOpen: $isHiringOpen, step: $step, isMuted: $isMuted, dodgerStyle: $dodgerStyle)';
}


}

/// @nodoc
abstract mixin class _$IndicatorStateCopyWith<$Res> implements $IndicatorStateCopyWith<$Res> {
  factory _$IndicatorStateCopyWith(_IndicatorState value, $Res Function(_IndicatorState) _then) = __$IndicatorStateCopyWithImpl;
@override @useResult
$Res call({
 bool isOpen, bool isHiringOpen, int step, bool isMuted, String? dodgerStyle
});




}
/// @nodoc
class __$IndicatorStateCopyWithImpl<$Res>
    implements _$IndicatorStateCopyWith<$Res> {
  __$IndicatorStateCopyWithImpl(this._self, this._then);

  final _IndicatorState _self;
  final $Res Function(_IndicatorState) _then;

/// Create a copy of IndicatorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isOpen = null,Object? isHiringOpen = null,Object? step = null,Object? isMuted = null,Object? dodgerStyle = freezed,}) {
  return _then(_IndicatorState(
isOpen: null == isOpen ? _self.isOpen : isOpen // ignore: cast_nullable_to_non_nullable
as bool,isHiringOpen: null == isHiringOpen ? _self.isHiringOpen : isHiringOpen // ignore: cast_nullable_to_non_nullable
as bool,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,isMuted: null == isMuted ? _self.isMuted : isMuted // ignore: cast_nullable_to_non_nullable
as bool,dodgerStyle: freezed == dodgerStyle ? _self.dodgerStyle : dodgerStyle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
