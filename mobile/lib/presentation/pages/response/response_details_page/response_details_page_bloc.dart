import 'package:app/domain/use_cases/get_response_details.dart';
import 'package:app/presentation/pages/response/response_details_page/response_details_page_state.dart';
import 'package:app/presentation/types/async_data.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResponseDetailsPageBloc extends Cubit<ResponseDetailsPageState> {
  final GetResponseDetails _getResponseDetails;

  ResponseDetailsPageBloc({
    @factoryParam required ResponseDetailsPageState initialState,
    required GetResponseDetails getResponseDetails,
  })  : _getResponseDetails = getResponseDetails,
        super(initialState);

  Future<void> loadInitialData({
    required String organizationId,
    required String projectId,
    required String formId,
    required String responseId,
  }) async {
    emit(state.copyWith(response: AsyncData.loading()));

    try {
      final response = await _getResponseDetails(
        organizationId: organizationId,
        projectId: projectId,
        formId: formId,
        responseId: responseId,
      );
      emit(
        state.copyWith(
          response: AsyncData.success(response),
        ),
      );
    } catch (error, trace) {
      emit(
        state.copyWith(
          response: AsyncData.error(error, trace),
        ),
      );
    }
  }
}
