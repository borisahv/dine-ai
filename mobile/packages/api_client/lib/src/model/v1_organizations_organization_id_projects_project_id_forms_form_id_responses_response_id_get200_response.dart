//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response_fields_inner.dart';
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response_submitted_by.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response.g.dart';

/// V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [submittedBy] 
/// * [fields] 
@BuiltValue()
abstract class V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response implements Built<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response, V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'createdAt')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updatedAt')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'submittedBy')
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy? get submittedBy;

  @BuiltValueField(wireName: r'fields')
  BuiltList<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner>? get fields;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response._();

  factory V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response([void updates(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder b)]) = _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response> get serializer => _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSerializer();
}

class _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSerializer implements PrimitiveSerializer<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response> {
  @override
  final Iterable<Type> types = const [V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response, _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response];

  @override
  final String wireName = r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updatedAt';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.submittedBy != null) {
      yield r'submittedBy';
      yield serializers.serialize(
        object.submittedBy,
        specifiedType: const FullType(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy),
      );
    }
    if (object.fields != null) {
      yield r'fields';
      yield serializers.serialize(
        object.fields,
        specifiedType: const FullType(BuiltList, [FullType(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        case r'submittedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy),
          ) as V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy;
          result.submittedBy.replace(valueDes);
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner)]),
          ) as BuiltList<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner>;
          result.fields.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

