import 'package:test/test.dart';
import 'package:api_client/api_client.dart';


/// tests for OrganizationApi
void main() {
  final instance = ApiClient().getOrganizationApi();

  group(OrganizationApi, () {
    // Organizations
    //
    //Future<BuiltList<Organization>> v1OrganizationsGet() async
    test('test v1OrganizationsGet', () async {
      // TODO
    });

    // Create organization
    //
    //Future<Organization> v1OrganizationsPost({ V1OrganizationsPostRequest v1OrganizationsPostRequest }) async
    test('test v1OrganizationsPost', () async {
      // TODO
    });

  });
}
