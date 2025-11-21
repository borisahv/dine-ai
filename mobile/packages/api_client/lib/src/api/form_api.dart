//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:api_client/src/api_util.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_form_id_get200_response.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_get200_response_inner.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_post200_response.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_post_request.dart';
import 'package:built_collection/built_collection.dart';

class FormApi {

  final Dio _dio;

  final Serializers _serializers;

  const FormApi(this._dio, this._serializers);

  /// v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet
  /// Form details
  ///
  /// Parameters:
  /// * [organizationId] 
  /// * [projectId] 
  /// * [formId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response>> v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet({ 
    required String organizationId,
    required String projectId,
    required String formId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/bff/web/organizations/{organizationId}/projects/{projectId}/forms/{formId}'.replaceAll('{' r'organizationId' '}', encodeQueryParameter(_serializers, organizationId, const FullType(String)).toString()).replaceAll('{' r'projectId' '}', encodeQueryParameter(_serializers, projectId, const FullType(String)).toString()).replaceAll('{' r'formId' '}', encodeQueryParameter(_serializers, formId, const FullType(String)).toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'Bearer',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response),
      ) as V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet
  /// Form list
  ///
  /// Parameters:
  /// * [organizationId] 
  /// * [projectId] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>>> v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet({ 
    required String organizationId,
    required String projectId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/bff/web/organizations/{organizationId}/projects/{projectId}/forms'.replaceAll('{' r'organizationId' '}', encodeQueryParameter(_serializers, organizationId, const FullType(String)).toString()).replaceAll('{' r'projectId' '}', encodeQueryParameter(_serializers, projectId, const FullType(String)).toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'Bearer',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner)]),
      ) as BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost
  /// Create a form
  ///
  /// Parameters:
  /// * [organizationId] 
  /// * [projectId] 
  /// * [v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response>> v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost({ 
    required String organizationId,
    required String projectId,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest? v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/bff/web/organizations/{organizationId}/projects/{projectId}/forms'.replaceAll('{' r'organizationId' '}', encodeQueryParameter(_serializers, organizationId, const FullType(String)).toString()).replaceAll('{' r'projectId' '}', encodeQueryParameter(_serializers, projectId, const FullType(String)).toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'Bearer',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest);
      _bodyData = v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest == null ? null : _serializers.serialize(v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response),
      ) as V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
