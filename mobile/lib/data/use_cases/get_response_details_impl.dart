import 'package:app/data/data_sources/api_data_source.dart';
import 'package:app/domain/models/form.dart';
import 'package:app/domain/use_cases/get_response_details.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: GetResponseDetails)
class GetResponseDetailsImpl implements GetResponseDetails {
  final ApiDataSource _api;

  GetResponseDetailsImpl({required ApiDataSource api}) : _api = api;

  @override
  Future<ResponseDetails> call({
    required String organizationId,
    required String projectId,
    required String formId,
    required String responseId,
  }) async {
    final result = await _api.repository
        .v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet(
          organizationId: organizationId,
          projectId: projectId,
          formId: formId,
          responseId: responseId,
        )
        .then((response) => response.data!);

    return ResponseDetails(
      id: responseId,
      createdAt: result.createdAt!,
      updatedAt: result.updatedAt!,
      submittedBy: User(
        id: result.submittedBy!.id!,
        firstName: result.submittedBy!.firstName!,
        lastName: result.submittedBy!.lastName!,
      ),
      fields: result.fields!.map((field) {
        return Field(
          id: field.id!,
          name: field.name!,
          intValues: field.intValues?.toList(),
          textValues: field.textValues?.toList(),
          type: FormFieldType.fromValue(field.type!),
        );
      }).toList(),
    );
  }
}
