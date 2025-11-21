import 'package:test/test.dart';
import 'package:api_client/api_client.dart';


/// tests for BffMobileApi
void main() {
  final instance = ApiClient().getBffMobileApi();

  group(BffMobileApi, () {
    // Mobile home page
    //
    //Future<BuiltList<V1BffMobileHomePageGet200ResponseInner>> v1BffMobileHomePageGet() async
    test('test v1BffMobileHomePageGet', () async {
      // TODO
    });

  });
}
