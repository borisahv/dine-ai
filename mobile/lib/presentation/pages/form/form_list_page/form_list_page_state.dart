import 'package:app/domain/repositories/form_repository.dart';
import 'package:flutter/widgets.dart' hide Form;
import 'package:freezed_annotation/freezed_annotation.dart';

part 'form_list_page_state.freezed.dart';

@freezed
class FormListPageState with _$FormListPageState {
  const factory FormListPageState({
    required AsyncSnapshot<List<Form>> forms,
  }) = _FormListPageState;
}
