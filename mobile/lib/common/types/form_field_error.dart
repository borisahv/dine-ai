import 'package:freezed_annotation/freezed_annotation.dart';

part 'form_field_error.freezed.dart';
part 'form_field_error.g.dart';

@freezed
class FormFieldError with _$FormFieldError {
  const factory FormFieldError({
    required String message,
    String? path,
    String? code,
  }) = _FormFieldError;

  factory FormFieldError.fromJson(Map<String, dynamic> json) =>
      _$FormFieldErrorFromJson(json);
}
