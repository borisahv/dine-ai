import 'package:api_client/src/model/error.dart';
import 'package:api_client/src/model/organization.dart';
import 'package:api_client/src/model/project.dart';
import 'package:api_client/src/model/v1_bff_mobile_home_page_get200_response.dart';
import 'package:api_client/src/model/v1_bff_mobile_home_page_get200_response_organizations_inner.dart';
import 'package:api_client/src/model/v1_bff_mobile_home_page_get200_response_organizations_inner_projects_inner.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_form_id_get200_response.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_form_id_get200_response_fields_inner.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_get200_response_inner.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_post200_response.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_post_request.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_post_request_fields_inner.dart';
import 'package:api_client/src/model/v1_login_post200_response.dart';
import 'package:api_client/src/model/v1_login_post_request.dart';
import 'package:api_client/src/model/v1_organizations_post_request.dart';
import 'package:api_client/src/model/v1_profile_get200_response.dart';
import 'package:api_client/src/model/v1_projects_post_request.dart';

final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

  ReturnType deserialize<ReturnType, BaseType>(dynamic value, String targetType, {bool growable= true}) {
      switch (targetType) {
        case 'String':
          return '$value' as ReturnType;
        case 'int':
          return (value is int ? value : int.parse('$value')) as ReturnType;
        case 'bool':
          if (value is bool) {
            return value as ReturnType;
          }
          final valueString = '$value'.toLowerCase();
          return (valueString == 'true' || valueString == '1') as ReturnType;
        case 'double':
          return (value is double ? value : double.parse('$value')) as ReturnType;
        case 'Error':
          return Error.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Organization':
          return Organization.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Project':
          return Project.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffMobileHomePageGet200Response':
          return V1BffMobileHomePageGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffMobileHomePageGet200ResponseOrganizationsInner':
          return V1BffMobileHomePageGet200ResponseOrganizationsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner':
          return V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response':
          return V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner':
          return V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner':
          return V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response':
          return V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest':
          return V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner':
          return V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1LoginPost200Response':
          return V1LoginPost200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1LoginPostRequest':
          return V1LoginPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1OrganizationsPostRequest':
          return V1OrganizationsPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1ProfileGet200Response':
          return V1ProfileGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'V1ProjectsPostRequest':
          return V1ProjectsPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        default:
          RegExpMatch? match;

          if (value is List && (match = _regList.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toList(growable: growable) as ReturnType;
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toSet() as ReturnType;
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)) != null) {
            targetType = match![1]!.trim(); // ignore: parameter_assignments
            return Map<String, BaseType>.fromIterables(
              value.keys as Iterable<String>,
              value.values.map((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable)),
            ) as ReturnType;
          }
          break;
    }
    throw Exception('Cannot deserialize');
  }