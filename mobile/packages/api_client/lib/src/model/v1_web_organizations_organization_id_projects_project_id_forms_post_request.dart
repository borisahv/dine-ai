//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/v1_web_organizations_organization_id_projects_project_id_forms_post_request_fields_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_web_organizations_organization_id_projects_project_id_forms_post_request.g.dart';

/// V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
///
/// Properties:
/// * [name] 
/// * [fields] 
@BuiltValue()
abstract class V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest implements Built<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest, V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'fields')
  BuiltList<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>? get fields;

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest._();

  factory V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest([void updates(V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder b)]) = _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest> get serializer => _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestSerializer();
}

class _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestSerializer implements PrimitiveSerializer<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest> {
  @override
  final Iterable<Type> types = const [V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest, _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest];

  @override
  final String wireName = r'V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest object, {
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
        specifiedType: const FullType(BuiltList, [FullType(V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder result,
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
            specifiedType: const FullType(BuiltList, [FullType(V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner)]),
          ) as BuiltList<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>;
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
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder();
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

