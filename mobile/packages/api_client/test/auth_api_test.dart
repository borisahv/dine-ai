import 'package:test/test.dart';
import 'package:api_client/api_client.dart';


/// tests for AuthApi
void main() {
  final instance = ApiClient().getAuthApi();

  group(AuthApi, () {
    // Login
    //
    //Future<V1LoginPost200Response> v1LoginPost({ V1LoginPostRequest v1LoginPostRequest }) async
    test('test v1LoginPost', () async {
      // TODO
    });

  });
}
