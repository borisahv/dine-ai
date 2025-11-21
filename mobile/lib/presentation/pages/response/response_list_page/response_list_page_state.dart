import 'package:app/domain/use_cases/get_responses.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'response_list_page_state.freezed.dart';

@freezed
class ResponseListPageState with _$ResponseListPageState {
  const factory ResponseListPageState({
    required AsyncSnapshot<List<Response>> responses,
  }) = _ResponseListPageState;
}
