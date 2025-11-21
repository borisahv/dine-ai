import 'package:api_client/api_client.dart';
import 'package:app/data/data_sources/api_data_source.dart';
import 'package:app/data/helpers.dart';
import 'package:app/domain/use_cases/save_response.dart';
import 'package:built_collection/built_collection.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: SaveResponse)
class SaveResponseImpl implements SaveResponse {
  final ApiDataSource _api;

  SaveResponseImpl({
    required ApiDataSource api,
  }) : _api = api;

  @override
  Future<void> call({
    required String organizationId,
    required String projectId,
    required String formId,
    required List<Field> fields,
  }) async {
    return throwFormFieldErrors(() async {
      await _api.repository
          .v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost(
        organizationId: organizationId,
        projectId: projectId,
        formId: formId,
        v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner:
            BuiltList.from(
          fields.map(
            (field) =>
                V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner(
              (b) => b
                ..id = field.id
                ..intValues = ListBuilder(field.intValues ?? [])
                ..textValues = ListBuilder(field.textValues ?? []),
            ),
          ),
        ),
      );
    });
  }
}
