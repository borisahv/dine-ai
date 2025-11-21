import 'package:app/domain/repositories/form_repository.dart';
import 'package:app/presentation/pages/form/form_list_page/form_list_page_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class FormListPageBloc extends Cubit<FormListPageState> {
  final FormRepository _formRepository;

  FormListPageBloc({
    @factoryParam required FormListPageState initialState,
    required FormRepository formRepository,
  })  : _formRepository = formRepository,
        super(initialState);

  Future<void> loadInitialData(String organizationId, String projectId) async {
    emit(state.copyWith(forms: AsyncSnapshot.waiting()));

    try {
      final forms = await _formRepository.findAll(organizationId, projectId);
      emit(
        state.copyWith(
          forms: AsyncSnapshot.withData(ConnectionState.done, forms),
        ),
      );
    } catch (error, trace) {
      emit(
        state.copyWith(
          forms: AsyncSnapshot.withError(ConnectionState.done, error, trace),
        ),
      );
    }
  }
}
