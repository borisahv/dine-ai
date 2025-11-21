import 'package:test/test.dart';
import 'package:api_client/api_client.dart';


/// tests for ProjectApi
void main() {
  final instance = ApiClient().getProjectApi();

  group(ProjectApi, () {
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

  });
}
