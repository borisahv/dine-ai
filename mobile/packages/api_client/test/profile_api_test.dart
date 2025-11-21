import 'package:test/test.dart';
import 'package:api_client/api_client.dart';


/// tests for ProfileApi
void main() {
  final instance = ApiClient().getProfileApi();

  group(ProfileApi, () {
    // Get connected user
    //
    //Future<V1ProfileGet200Response> v1ProfileGet() async
    test('test v1ProfileGet', () async {
      // TODO
    });

  });
}
