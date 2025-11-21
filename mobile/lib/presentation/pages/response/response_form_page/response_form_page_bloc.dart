import 'package:app/domain/repositories/form_repository.dart'
    as form_repository;
import 'package:app/domain/use_cases/save_response.dart' as save_response;
import 'package:app/presentation/pages/response/response_form_page/response_form_page_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResponseFormPageBloc extends Cubit<ResponseFormPageState> {
  final form_repository.FormRepository _formRepository;
  final save_response.SaveResponse _saveResponse;

  ResponseFormPageBloc({
    @factoryParam required ResponseFormPageState initialState,
    required form_repository.FormRepository formRepository,
    required save_response.SaveResponse saveResponse,
  })  : _formRepository = formRepository,
        _saveResponse = saveResponse,
        super(initialState);

  Future<void> loadInitialData(
    String organizationId,
    String projectId,
    String formId,
  ) async {
    emit(state.copyWith(form: AsyncSnapshot.waiting()));

    try {
      final form =
          await _formRepository.getOne(organizationId, projectId, formId);
      emit(
        state.copyWith(
          form: AsyncSnapshot.withData(ConnectionState.done, form),
        ),
      );
    } catch (error, trace) {
      emit(
        state.copyWith(
          form: AsyncSnapshot.withError(ConnectionState.done, error, trace),
        ),
      );
    }
  }

  Future<void> submit(
    String organizationId,
    String projectId,
    String formId,
    Map<String, dynamic> values,
  ) async {
    emit(state.copyWith(submitting: true));

    final fields = values.entries.map(
      ((entry) {
        final field = state.form.data!.fields
            .firstWhere((field) => field.id == entry.key);

        return save_response.Field(
          id: entry.key,
          intValues: field.type == 'number' && entry.value != null
              ? [int.parse('${entry.value}')]
              : null,
          textValues: field.type == 'text' && entry.value != null
              ? [entry.value as String]
              : null,
        );
      }),
    ).toList();

    try {
      await _saveResponse(
        organizationId: organizationId,
        projectId: projectId,
        formId: formId,
        fields: fields,
      );
    } finally {
      emit(
        state.copyWith(
          submitting: false,
        ),
      );
    }
  }
}
