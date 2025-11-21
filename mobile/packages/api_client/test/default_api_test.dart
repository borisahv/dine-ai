import 'package:test/test.dart';
import 'package:api_client/api_client.dart';


/// tests for DefaultApi
void main() {
  final instance = ApiClient().getDefaultApi();

  group(DefaultApi, () {
    // Login
    //
    //Future<V1LoginPost200Response> v1LoginPost({ V1LoginPostRequest v1LoginPostRequest }) async
    test('test v1LoginPost', () async {
      // TODO
    });

    // Mobile home page
    //
    //Future<V1MobileHomePageGet200Response> v1MobileHomePageGet() async
    test('test v1MobileHomePageGet', () async {
      // TODO
    });

    // Form list
    //
    //Future<BuiltList<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>> v1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet(String organizationId, String projectId) async
    test('test v1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet', () async {
      // TODO
    });

    // Organizations
    //
    //Future<BuiltList<Organization>> v1OrganizationsGet() async
    test('test v1OrganizationsGet', () async {
      // TODO
    });

    // Form details
    //
    //Future<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response> v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet(String organizationId, String projectId, String formId) async
    test('test v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet', () async {
      // TODO
    });

    // Create organization
    //
    //Future<Organization> v1OrganizationsPost({ V1OrganizationsPostRequest v1OrganizationsPostRequest }) async
    test('test v1OrganizationsPost', () async {
      // TODO
    });

    // Get connected user
    //
    //Future<V1ProfileGet200Response> v1ProfileGet() async
    test('test v1ProfileGet', () async {
      // TODO
    });

    // Projects
    //
    //Future<BuiltList<Project>> v1ProjectsGet() async
    test('test v1ProjectsGet', () async {
      // TODO
    });

    // Create project
    //
    //Future<Project> v1ProjectsPost({ V1ProjectsPostRequest v1ProjectsPostRequest }) async
    test('test v1ProjectsPost', () async {
      // TODO
    });

    // Form list
    //
    //Future<BuiltList<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>> v1WebOrganizationsOrganizationIdProjectsProjectIdFormsGet(String organizationId, String projectId) async
    test('test v1WebOrganizationsOrganizationIdProjectsProjectIdFormsGet', () async {
      // TODO
    });

    // Create a form
    //
    //Future<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response> v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost(String organizationId, String projectId, { V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest }) async
    test('test v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost', () async {
      // TODO
    });

  });
}
