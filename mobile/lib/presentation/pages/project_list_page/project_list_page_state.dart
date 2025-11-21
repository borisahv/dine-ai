import 'package:app/domain/repositories/home_page_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_list_page_state.freezed.dart';

@freezed
class ProjectListPageState with _$ProjectListPageState {
  const factory ProjectListPageState({
    required AsyncSnapshot<HomePageRepositoryInitialDataResult> initialData,
  }) = _ProjectListPageState;
}
