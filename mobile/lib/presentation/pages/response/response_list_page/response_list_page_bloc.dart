import 'package:app/domain/use_cases/get_responses.dart';
import 'package:app/presentation/pages/response/response_list_page/response_list_page_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResponseListPageBloc extends Cubit<ResponseListPageState> {
  final GetResponses _getResponses;

  ResponseListPageBloc({
    @factoryParam required ResponseListPageState initialState,
    required GetResponses getResponses,
  })  : _getResponses = getResponses,
        super(initialState);

  Future<void> loadInitialData({
    required String organizationId,
    required String projectId,
    required String formId,
  }) async {
    emit(state.copyWith(responses: AsyncSnapshot.waiting()));

    try {
      final forms = await _getResponses(
        organizationId: organizationId,
        projectId: projectId,
        formId: formId,
      );
      emit(
        state.copyWith(
          responses: AsyncSnapshot.withData(ConnectionState.done, forms),
        ),
      );
    } catch (error, trace) {
      emit(
        state.copyWith(
          responses:
              AsyncSnapshot.withError(ConnectionState.done, error, trace),
        ),
      );
    }
  }
}
