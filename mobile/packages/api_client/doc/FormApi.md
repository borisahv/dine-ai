# api_client.api.FormApi

## Load the API package
```dart
import 'package:api_client/api.dart';
```

All URIs are relative to *http://localhost:4000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet**](FormApi.md#v1bffweborganizationsorganizationidprojectsprojectidformsformidget) | **GET** /v1/bff/web/organizations/{organizationId}/projects/{projectId}/forms/{formId} | 
[**v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet**](FormApi.md#v1bffweborganizationsorganizationidprojectsprojectidformsget) | **GET** /v1/bff/web/organizations/{organizationId}/projects/{projectId}/forms | 
[**v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost**](FormApi.md#v1bffweborganizationsorganizationidprojectsprojectidformspost) | **POST** /v1/bff/web/organizations/{organizationId}/projects/{projectId}/forms | 


# **v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet**
> V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet(organizationId, projectId, formId)



Form details

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getFormApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 
final String formId = formId_example; // String | 

try {
    final response = api.v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet(organizationId, projectId, formId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling FormApi->v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 
 **formId** | **String**|  | 

### Return type

[**V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response**](V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet**
> BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner> v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet(organizationId, projectId)



Form list

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getFormApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 

try {
    final response = api.v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet(organizationId, projectId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling FormApi->v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 

### Return type

[**BuiltList&lt;V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner&gt;**](V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost**
> V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost(organizationId, projectId, v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest)



Create a form

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getFormApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 
final V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest = ; // V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest | 

try {
    final response = api.v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost(organizationId, projectId, v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling FormApi->v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 
 **v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest** | [**V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest**](V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest.md)|  | [optional] 

### Return type

[**V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response**](V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

