import 'package:freezed_annotation/freezed_annotation.dart';

part 'indicator_state.freezed.dart';

@freezed
abstract class IndicatorState with _$IndicatorState {
  const IndicatorState._();
  const factory IndicatorState({
    @Default(false) bool isOpen,
    @Default(false) bool isHiringOpen,
    @Default(0) int step,
    @Default(false) bool isMuted,
    String? dodgerStyle,
  }) = _IndicatorState;
}
