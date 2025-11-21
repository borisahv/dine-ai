import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'form_field_state.freezed.dart';

@freezed
class DmsFormFieldState<T> with _$DmsFormFieldState<T> {
  const factory DmsFormFieldState({
    required String name,
    T? value,
    FormFieldValidator<T>? validator,
  }) = _DmsFormFieldState<T>;
}
