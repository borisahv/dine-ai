//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_web_organizations_organization_id_projects_project_id_forms_post200_response.g.dart';

/// V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
///
/// Properties:
/// * [id] 
@BuiltValue()
abstract class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response implements Built<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response, V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response._();

  factory V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response([void updates(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder b)]) = _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response> get serializer => _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseSerializer();
}

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseSerializer implements PrimitiveSerializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response> {
  @override
  final Iterable<Type> types = const [V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response, _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response];

  @override
  final String wireName = r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder();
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

