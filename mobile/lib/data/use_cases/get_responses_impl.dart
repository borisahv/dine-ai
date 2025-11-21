import 'package:app/data/data_sources/api_data_source.dart';
import 'package:app/domain/use_cases/get_responses.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: GetResponses)
class GetResponsesImpl implements GetResponses {
  final ApiDataSource _api;

  GetResponsesImpl({
    required ApiDataSource api,
  }) : _api = api;

  @override
  Future<List<Response>> call({
    required String organizationId,
    required String projectId,
    required String formId,
  }) async {
    final result = await _api.repository
        .v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet(
          organizationId: organizationId,
          projectId: projectId,
          formId: formId,
        )
        .then((response) => response.data!);

    return result.map((response) {
      final submittedBy = response.submittedBy!;
      return Response(
        id: response.id!,
        updatedAt: response.updatedAt!,
        submittedBy: User(
          id: submittedBy.id!,
          firstName: submittedBy.firstName!,
          lastName: submittedBy.lastName!,
        ),
      );
    }).toList();
  }
}
