import 'package:app/presentation/types/form_field_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_page_state.freezed.dart';

@freezed
class LoginPageFormFields with _$LoginPageFormFields {
  const factory LoginPageFormFields({
    required DmsFormFieldState<String> email,
    required DmsFormFieldState<String> password,
  }) = _LoginPageFormFields;
}

@freezed
class LoginPageState with _$LoginPageState {
  const factory LoginPageState({
    required bool progress,
    required LoginPageFormFields fields,
  }) = _LoginPageState;
}
