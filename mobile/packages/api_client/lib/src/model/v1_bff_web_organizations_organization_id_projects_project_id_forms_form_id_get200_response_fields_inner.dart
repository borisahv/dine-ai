//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_web_organizations_organization_id_projects_project_id_forms_form_id_get200_response_fields_inner.g.dart';

/// V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [mandatory] 
/// * [type] 
@BuiltValue()
abstract class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner implements Built<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner, V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'mandatory')
  bool? get mandatory;

  @BuiltValueField(wireName: r'type')
  String? get type;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner._();

  factory V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner([void updates(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder b)]) = _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner> get serializer => _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerSerializer();
}

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerSerializer implements PrimitiveSerializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner> {
  @override
  final Iterable<Type> types = const [V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner, _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner];

  @override
  final String wireName = r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner object, {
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
    if (object.mandatory != null) {
      yield r'mandatory';
      yield serializers.serialize(
        object.mandatory,
        specifiedType: const FullType(bool),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder result,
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
        case r'mandatory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.mandatory = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder();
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

