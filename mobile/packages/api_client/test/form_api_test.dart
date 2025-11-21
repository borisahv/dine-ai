import 'package:test/test.dart';
import 'package:api_client/api_client.dart';


/// tests for FormApi
void main() {
  final instance = ApiClient().getFormApi();

  group(FormApi, () {
    // Form details
    //
    //Future<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response> v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet(String organizationId, String projectId, String formId) async
    test('test v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet', () async {
      // TODO
    });

    // Form list
    //
    //Future<BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>> v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet(String organizationId, String projectId) async
    test('test v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet', () async {
      // TODO
    });

    // Create a form
    //
    //Future<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response> v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost(String organizationId, String projectId, { V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest }) async
    test('test v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost', () async {
      // TODO
    });

  });
}
