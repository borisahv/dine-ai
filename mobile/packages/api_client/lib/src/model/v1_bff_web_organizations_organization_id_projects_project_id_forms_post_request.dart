//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_post_request_fields_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_web_organizations_organization_id_projects_project_id_forms_post_request.g.dart';

/// V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
///
/// Properties:
/// * [name] 
/// * [fields] 
@BuiltValue()
abstract class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest implements Built<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest, V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'fields')
  BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>? get fields;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest._();

  factory V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest([void updates(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder b)]) = _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest> get serializer => _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestSerializer();
}

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestSerializer implements PrimitiveSerializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest> {
  @override
  final Iterable<Type> types = const [V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest, _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest];

  @override
  final String wireName = r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.fields != null) {
      yield r'fields';
      yield serializers.serialize(
        object.fields,
        specifiedType: const FullType(BuiltList, [FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner)]),
          ) as BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>;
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
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder();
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

