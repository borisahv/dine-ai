import 'package:app/domain/use_cases/get_response_details.dart';
import 'package:app/presentation/types/async_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'response_details_page_state.freezed.dart';

@freezed
class ResponseDetailsPageState with _$ResponseDetailsPageState {
  const factory ResponseDetailsPageState({
    required AsyncData<ResponseDetails> response,
  }) = _ResponseDetailsPageState;
}
