//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/v1_bff_web_organizations_organization_id_projects_project_id_forms_form_id_get200_response_fields_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_web_organizations_organization_id_projects_project_id_forms_form_id_get200_response.g.dart';

/// V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [fields] 
@BuiltValue()
abstract class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response implements Built<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response, V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'fields')
  BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner>? get fields;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response._();

  factory V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response([void updates(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder b)]) = _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response> get serializer => _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseSerializer();
}

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseSerializer implements PrimitiveSerializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response> {
  @override
  final Iterable<Type> types = const [V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response, _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response];

  @override
  final String wireName = r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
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
        specifiedType: const FullType(BuiltList, [FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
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
            specifiedType: const FullType(BuiltList, [FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner)]),
          ) as BuiltList<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner>;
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
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder();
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

