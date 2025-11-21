import 'package:app/data/data_sources/api_data_source.dart';
import 'package:app/domain/repositories/form_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: FormRepository)
class FormRepositoryImpl implements FormRepository {
  final ApiDataSource _api;

  FormRepositoryImpl({required ApiDataSource api}) : _api = api;

  @override
  Future<List<Form>> findAll(String organizationId, String projectId) async {
    final result = await _api.repository
        .v1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet(
          organizationId: organizationId,
          projectId: projectId,
        )
        .then((response) => response.data!);

    return [
      for (final form in result)
        Form(
          id: form.id!,
          name: form.name!,
        ),
    ];
  }

  @override
  Future<FormDetails> getOne(
    String organizationId,
    String projectId,
    String formId,
  ) async {
    final result = await _api.repository
        .v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet(
          organizationId: organizationId,
          projectId: projectId,
          formId: formId,
        )
        .then((response) => response.data!);

    return FormDetails(
      id: result.id!,
      name: result.name!,
      fields: result.fields!.map((field) {
        return Field(
          id: field.id!,
          name: field.name!,
          mandatory: field.mandatory!,
          type: field.type!,
        );
      }).toList(),
    );
  }
}
