# api_client.api.BffMobileApi

## Load the API package
```dart
import 'package:api_client/api.dart';
```

All URIs are relative to *http://localhost:4000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1BffMobileHomePageGet**](BffMobileApi.md#v1bffmobilehomepageget) | **GET** /v1/bff/mobile/home-page | 


# **v1BffMobileHomePageGet**
> V1BffMobileHomePageGet200Response v1BffMobileHomePageGet()



Mobile home page

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getBffMobileApi();

try {
    final response = api.v1BffMobileHomePageGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling BffMobileApi->v1BffMobileHomePageGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1BffMobileHomePageGet200Response**](V1BffMobileHomePageGet200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

