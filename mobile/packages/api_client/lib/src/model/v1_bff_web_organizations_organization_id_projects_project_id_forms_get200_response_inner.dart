//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_web_organizations_organization_id_projects_project_id_forms_get200_response_inner.g.dart';

/// V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
///
/// Properties:
/// * [name] 
/// * [id] 
@BuiltValue()
abstract class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner implements Built<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner, V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'id')
  String? get id;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner._();

  factory V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner([void updates(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder b)]) = _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner> get serializer => _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerSerializer();
}

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerSerializer implements PrimitiveSerializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner> {
  @override
  final Iterable<Type> types = const [V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner, _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner];

  @override
  final String wireName = r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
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
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder result,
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
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder();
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

