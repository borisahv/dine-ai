//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_web_organizations_organization_id_projects_project_id_forms_post_request_fields_inner.g.dart';

/// V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
///
/// Properties:
/// * [name] 
/// * [mandatory] 
/// * [type] 
@BuiltValue()
abstract class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner implements Built<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner, V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'mandatory')
  bool? get mandatory;

  @BuiltValueField(wireName: r'type')
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum? get type;
  // enum typeEnum {  text,  number,  };

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner._();

  factory V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner([void updates(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder b)]) = _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner> get serializer => _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerSerializer();
}

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerSerializer implements PrimitiveSerializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner> {
  @override
  final Iterable<Type> types = const [V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner, _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner];

  @override
  final String wireName = r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
        specifiedType: const FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder result,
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
            specifiedType: const FullType(V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum),
          ) as V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum;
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
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder();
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

class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'text')
  static const V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum text = _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_text;
  @BuiltValueEnumConst(wireName: r'number')
  static const V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum number = _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_number;

  static Serializer<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum> get serializer => _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumSerializer;

  const V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum._(String name): super(name);

  static BuiltSet<V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum> get values => _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumValues;
  static V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum valueOf(String name) => _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumValueOf(name);
}

