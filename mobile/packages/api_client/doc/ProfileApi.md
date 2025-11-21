# api_client.api.ProfileApi

## Load the API package
```dart
import 'package:api_client/api.dart';
```

All URIs are relative to *http://localhost:4000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ProfileGet**](ProfileApi.md#v1profileget) | **GET** /v1/profile | 


# **v1ProfileGet**
> V1ProfileGet200Response v1ProfileGet()



Get connected user

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getProfileApi();

try {
    final response = api.v1ProfileGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProfileApi->v1ProfileGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ProfileGet200Response**](V1ProfileGet200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

