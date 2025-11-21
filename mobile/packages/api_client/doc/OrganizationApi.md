# api_client.api.OrganizationApi

## Load the API package
```dart
import 'package:api_client/api.dart';
```

All URIs are relative to *http://localhost:4000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1OrganizationsGet**](OrganizationApi.md#v1organizationsget) | **GET** /v1/organizations | 
[**v1OrganizationsPost**](OrganizationApi.md#v1organizationspost) | **POST** /v1/organizations | 


# **v1OrganizationsGet**
> BuiltList<Organization> v1OrganizationsGet()



Organizations

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getOrganizationApi();

try {
    final response = api.v1OrganizationsGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling OrganizationApi->v1OrganizationsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;Organization&gt;**](Organization.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1OrganizationsPost**
> Organization v1OrganizationsPost(v1OrganizationsPostRequest)



Create organization

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getOrganizationApi();
final V1OrganizationsPostRequest v1OrganizationsPostRequest = ; // V1OrganizationsPostRequest | 

try {
    final response = api.v1OrganizationsPost(v1OrganizationsPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling OrganizationApi->v1OrganizationsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1OrganizationsPostRequest** | [**V1OrganizationsPostRequest**](V1OrganizationsPostRequest.md)|  | [optional] 

### Return type

[**Organization**](Organization.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

