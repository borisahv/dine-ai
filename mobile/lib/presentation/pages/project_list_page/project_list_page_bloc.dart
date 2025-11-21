import 'package:app/domain/repositories/home_page_repository.dart';
import 'package:app/presentation/pages/project_list_page/project_list_page_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProjectListPageBloc extends Cubit<ProjectListPageState> {
  final HomePageRepository _projectListPageRepository;

  ProjectListPageBloc({
    @factoryParam required ProjectListPageState initialState,
    required HomePageRepository homePageRepository,
  })  : _projectListPageRepository = homePageRepository,
        super(initialState);

  Future<void> loadInitialData() async {
    emit(state.copyWith(initialData: AsyncSnapshot.waiting()));

    try {
      final initialData = await _projectListPageRepository.initialData();
      emit(
        state.copyWith(
          initialData:
              AsyncSnapshot.withData(ConnectionState.done, initialData),
        ),
      );
    } catch (error, trace) {
      emit(
        state.copyWith(
          initialData:
              AsyncSnapshot.withError(ConnectionState.done, error, trace),
        ),
      );
    }
  }
}
