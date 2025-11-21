# api_client.api.ProjectApi

## Load the API package
```dart
import 'package:api_client/api.dart';
```

All URIs are relative to *http://localhost:4000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ProjectsGet**](ProjectApi.md#v1projectsget) | **GET** /v1/projects | 
[**v1ProjectsPost**](ProjectApi.md#v1projectspost) | **POST** /v1/projects | 


# **v1ProjectsGet**
> BuiltList<Project> v1ProjectsGet()



Projects

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getProjectApi();

try {
    final response = api.v1ProjectsGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectApi->v1ProjectsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;Project&gt;**](Project.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ProjectsPost**
> Project v1ProjectsPost(v1ProjectsPostRequest)



Create project

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getProjectApi();
final V1ProjectsPostRequest v1ProjectsPostRequest = ; // V1ProjectsPostRequest | 

try {
    final response = api.v1ProjectsPost(v1ProjectsPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ProjectApi->v1ProjectsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1ProjectsPostRequest** | [**V1ProjectsPostRequest**](V1ProjectsPostRequest.md)|  | [optional] 

### Return type

[**Project**](Project.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

