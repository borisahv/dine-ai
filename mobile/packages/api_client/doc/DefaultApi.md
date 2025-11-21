# api_client.api.DefaultApi

## Load the API package
```dart
import 'package:api_client/api.dart';
```

All URIs are relative to *http://192.168.1.121:4000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1LoginPost**](DefaultApi.md#v1loginpost) | **POST** /v1/login | 
[**v1MobileHomePageGet**](DefaultApi.md#v1mobilehomepageget) | **GET** /v1/mobile/home-page | 
[**v1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet**](DefaultApi.md#v1mobileorganizationsorganizationidprojectsprojectidformsget) | **GET** /v1/mobile/organizations/{organizationId}/projects/{projectId}/forms | 
[**v1OrganizationsGet**](DefaultApi.md#v1organizationsget) | **GET** /v1/organizations | 
[**v1OrganizationsOrganizationIdProjectsPost**](DefaultApi.md#v1organizationsorganizationidprojectspost) | **POST** /v1/organizations/{organizationId}/projects | 
[**v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet**](DefaultApi.md#v1organizationsorganizationidprojectsprojectidformsformidget) | **GET** /v1/organizations/{organizationId}/projects/{projectId}/forms/{formId} | 
[**v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet**](DefaultApi.md#v1organizationsorganizationidprojectsprojectidformsformidresponsesget) | **GET** /v1/organizations/{organizationId}/projects/{projectId}/forms/{formId}/responses | 
[**v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost**](DefaultApi.md#v1organizationsorganizationidprojectsprojectidformsformidresponsespost) | **POST** /v1/organizations/{organizationId}/projects/{projectId}/forms/{formId}/responses | 
[**v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet**](DefaultApi.md#v1organizationsorganizationidprojectsprojectidformsformidresponsesresponseidget) | **GET** /v1/organizations/{organizationId}/projects/{projectId}/forms/{formId}/responses/{responseId} | 
[**v1OrganizationsPost**](DefaultApi.md#v1organizationspost) | **POST** /v1/organizations | 
[**v1ProfileGet**](DefaultApi.md#v1profileget) | **GET** /v1/profile | 
[**v1ProjectsGet**](DefaultApi.md#v1projectsget) | **GET** /v1/projects | 
[**v1WebOrganizationsOrganizationIdProjectsProjectIdFormsGet**](DefaultApi.md#v1weborganizationsorganizationidprojectsprojectidformsget) | **GET** /v1/web/organizations/{organizationId}/projects/{projectId}/forms | 
[**v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost**](DefaultApi.md#v1weborganizationsorganizationidprojectsprojectidformspost) | **POST** /v1/web/organizations/{organizationId}/projects/{projectId}/forms | 


# **v1LoginPost**
> V1LoginPost200Response v1LoginPost(v1LoginPostRequest)



Login

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final V1LoginPostRequest v1LoginPostRequest = ; // V1LoginPostRequest | 

try {
    final response = api.v1LoginPost(v1LoginPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1LoginPost: $e\n');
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

# **v1MobileHomePageGet**
> V1MobileHomePageGet200Response v1MobileHomePageGet()



Mobile home page

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();

try {
    final response = api.v1MobileHomePageGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1MobileHomePageGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1MobileHomePageGet200Response**](V1MobileHomePageGet200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet**
> BuiltList<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner> v1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet(organizationId, projectId)



Form list

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 

try {
    final response = api.v1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet(organizationId, projectId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 

### Return type

[**BuiltList&lt;V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner&gt;**](V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1OrganizationsGet**
> BuiltList<Organization> v1OrganizationsGet()



Organizations

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();

try {
    final response = api.v1OrganizationsGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1OrganizationsGet: $e\n');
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

# **v1OrganizationsOrganizationIdProjectsPost**
> Project v1OrganizationsOrganizationIdProjectsPost(organizationId, v1OrganizationsOrganizationIdProjectsPostRequest)



Create project

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final String organizationId = organizationId_example; // String | 
final V1OrganizationsOrganizationIdProjectsPostRequest v1OrganizationsOrganizationIdProjectsPostRequest = ; // V1OrganizationsOrganizationIdProjectsPostRequest | 

try {
    final response = api.v1OrganizationsOrganizationIdProjectsPost(organizationId, v1OrganizationsOrganizationIdProjectsPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1OrganizationsOrganizationIdProjectsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **v1OrganizationsOrganizationIdProjectsPostRequest** | [**V1OrganizationsOrganizationIdProjectsPostRequest**](V1OrganizationsOrganizationIdProjectsPostRequest.md)|  | [optional] 

### Return type

[**Project**](Project.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet**
> V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet(organizationId, projectId, formId)



Form details

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 
final String formId = formId_example; // String | 

try {
    final response = api.v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet(organizationId, projectId, formId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 
 **formId** | **String**|  | 

### Return type

[**V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response**](V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet**
> BuiltList<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner> v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet(organizationId, projectId, formId)



Get responses

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 
final String formId = formId_example; // String | 

try {
    final response = api.v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet(organizationId, projectId, formId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 
 **formId** | **String**|  | 

### Return type

[**BuiltList&lt;V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner&gt;**](V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost**
> V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost200Response v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost(organizationId, projectId, formId, v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner)



Add a response

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 
final String formId = formId_example; // String | 
final BuiltList<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner> v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner = ; // BuiltList<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner> | 

try {
    final response = api.v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost(organizationId, projectId, formId, v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 
 **formId** | **String**|  | 
 **v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner** | [**BuiltList&lt;V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner&gt;**](V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner.md)|  | [optional] 

### Return type

[**V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost200Response**](V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet**
> V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet(organizationId, projectId, formId, responseId)



Form details

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 
final String formId = formId_example; // String | 
final String responseId = responseId_example; // String | 

try {
    final response = api.v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet(organizationId, projectId, formId, responseId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 
 **formId** | **String**|  | 
 **responseId** | **String**|  | 

### Return type

[**V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response**](V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1OrganizationsPost**
> Organization v1OrganizationsPost(v1OrganizationsOrganizationIdProjectsPostRequest)



Create organization

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final V1OrganizationsOrganizationIdProjectsPostRequest v1OrganizationsOrganizationIdProjectsPostRequest = ; // V1OrganizationsOrganizationIdProjectsPostRequest | 

try {
    final response = api.v1OrganizationsPost(v1OrganizationsOrganizationIdProjectsPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1OrganizationsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1OrganizationsOrganizationIdProjectsPostRequest** | [**V1OrganizationsOrganizationIdProjectsPostRequest**](V1OrganizationsOrganizationIdProjectsPostRequest.md)|  | [optional] 

### Return type

[**Organization**](Organization.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ProfileGet**
> V1ProfileGet200Response v1ProfileGet()



Get connected user

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();

try {
    final response = api.v1ProfileGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1ProfileGet: $e\n');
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

# **v1ProjectsGet**
> BuiltList<Project> v1ProjectsGet()



Projects

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();

try {
    final response = api.v1ProjectsGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1ProjectsGet: $e\n');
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

# **v1WebOrganizationsOrganizationIdProjectsProjectIdFormsGet**
> BuiltList<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner> v1WebOrganizationsOrganizationIdProjectsProjectIdFormsGet(organizationId, projectId)



Form list

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 

try {
    final response = api.v1WebOrganizationsOrganizationIdProjectsProjectIdFormsGet(organizationId, projectId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1WebOrganizationsOrganizationIdProjectsProjectIdFormsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 

### Return type

[**BuiltList&lt;V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner&gt;**](V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost**
> V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost200Response v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost(organizationId, projectId, v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest)



Create a form

### Example
```dart
import 'package:api_client/api.dart';

final api = ApiClient().getDefaultApi();
final String organizationId = organizationId_example; // String | 
final String projectId = projectId_example; // String | 
final V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest = ; // V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest | 

try {
    final response = api.v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost(organizationId, projectId, v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **organizationId** | **String**|  | 
 **projectId** | **String**|  | 
 **v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest** | [**V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest**](V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest.md)|  | [optional] 

### Return type

[**V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost200Response**](V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

