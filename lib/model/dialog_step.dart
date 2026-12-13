import 'package:freezed_annotation/freezed_annotation.dart';

part 'dialog_step.freezed.dart';

@freezed
abstract class DialogStep with _$DialogStep {
  const factory DialogStep({
    required String title,
    required String text,
    @Default(null) String? yes,
    @Default(null) String? no,
    @Default(null) String? close,
    @Default(null) int? dodge,
  }) = _DialogStep;
}
