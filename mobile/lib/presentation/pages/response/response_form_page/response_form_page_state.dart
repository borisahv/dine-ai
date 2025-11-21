import 'package:app/domain/repositories/form_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'response_form_page_state.freezed.dart';

@freezed
class ResponseFormPageState with _$ResponseFormPageState {
  const factory ResponseFormPageState({
    required AsyncSnapshot<FormDetails> form,
    required bool submitting,
  }) = _ResponseFormPageState;
}
