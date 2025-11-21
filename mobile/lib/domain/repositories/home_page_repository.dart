import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_page_repository.freezed.dart';

@freezed
class Project with _$Project {
  const factory Project({
    required String name,
    required String id,
  }) = _Project;
}

@freezed
class Organization with _$Organization {
  const factory Organization({
    required String name,
    required String id,
    required List<Project> projects,
  }) = _Organization;
}

@freezed
class HomePageRepositoryInitialDataResult
    with _$HomePageRepositoryInitialDataResult {
  const factory HomePageRepositoryInitialDataResult({
    required List<Organization> organizations,
  }) = _HomePageRepositoryInitialDataResult;
}

abstract class HomePageRepository {
  Future<HomePageRepositoryInitialDataResult> initialData();
}
