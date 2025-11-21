//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:api_client/src/date_serializer.dart';
import 'package:api_client/src/model/date.dart';

import 'package:api_client/src/model/error.dart';
import 'package:api_client/src/model/organization.dart';
import 'package:api_client/src/model/project.dart';
import 'package:api_client/src/model/v1_login_post200_response.dart';
import 'package:api_client/src/model/v1_login_post_request.dart';
import 'package:api_client/src/model/v1_mobile_home_page_get200_response.dart';
import 'package:api_client/src/model/v1_mobile_home_page_get200_response_organizations_inner.dart';
import 'package:api_client/src/model/v1_mobile_home_page_get200_response_organizations_inner_projects_inner.dart';
import 'package:api_client/src/model/v1_mobile_organizations_organization_id_projects_project_id_forms_get200_response_inner.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_post_request.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_get200_response.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_get200_response_fields_inner.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_get200_response_inner.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_post200_response.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_post_request_inner.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response_fields_inner.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response_submitted_by.dart';
import 'package:api_client/src/model/v1_profile_get200_response.dart';
import 'package:api_client/src/model/v1_web_organizations_organization_id_projects_project_id_forms_post_request.dart';
import 'package:api_client/src/model/v1_web_organizations_organization_id_projects_project_id_forms_post_request_fields_inner.dart';

part 'serializers.g.dart';

@SerializersFor([
  Error,
  Organization,
  Project,
  V1LoginPost200Response,
  V1LoginPostRequest,
  V1MobileHomePageGet200Response,
  V1MobileHomePageGet200ResponseOrganizationsInner,
  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner,
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner,
  V1OrganizationsOrganizationIdProjectsPostRequest,
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response,
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner,
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner,
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPost200Response,
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner,
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response,
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner,
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy,
  V1ProfileGet200Response,
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest,
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Organization)]),
        () => ListBuilder<Organization>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner)]),
        () => ListBuilder<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Project)]),
        () => ListBuilder<Project>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner)]),
        () => ListBuilder<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner)]),
        () => ListBuilder<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
