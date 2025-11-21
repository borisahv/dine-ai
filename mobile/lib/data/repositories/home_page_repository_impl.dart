import 'package:app/data/data_sources/api_data_source.dart';
import 'package:app/domain/repositories/home_page_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: HomePageRepository)
class HomePageRepositoryImpl implements HomePageRepository {
  final ApiDataSource _api;

  HomePageRepositoryImpl({required ApiDataSource api}) : _api = api;

  @override
  Future<HomePageRepositoryInitialDataResult> initialData() async {
    final result = await _api.repository
        .v1MobileHomePageGet()
        .then((response) => response.data!);

    return HomePageRepositoryInitialDataResult(
      organizations: result.organizations!.map((organization) {
        return Organization(
          id: organization.id!,
          name: organization.name!,
          projects: organization.projects!.map((project) {
            return Project(
              name: project.name!,
              id: project.id!,
            );
          }).toList(),
        );
      }).toList(),
    );
  }
}
