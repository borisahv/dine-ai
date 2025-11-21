# api_client.api.AuthApi

## Load the API package
```dart
import 'package:api_client/api.dart';
```

All URIs are relative to *http://localhost:4000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1LoginPost**](AuthApi.md#v1loginpost) | **POST** /v1/login | 


# **v1LoginPost**
> V1LoginPost200Response v1LoginPost(v1LoginPostRequest)



Login

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getAuthApi();
final V1LoginPostRequest v1LoginPostRequest = ; // V1LoginPostRequest | 

try {
    final response = api.v1LoginPost(v1LoginPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthApi->v1LoginPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1LoginPostRequest** | [**V1LoginPostRequest**](V1LoginPostRequest.md)|  | [optional] 

### Return type

[**V1LoginPost200Response**](V1LoginPost200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

