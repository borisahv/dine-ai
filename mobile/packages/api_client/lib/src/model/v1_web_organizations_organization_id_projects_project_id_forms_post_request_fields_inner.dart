//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_web_organizations_organization_id_projects_project_id_forms_post_request_fields_inner.g.dart';

/// V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
///
/// Properties:
/// * [name] 
/// * [mandatory] 
/// * [type] 
@BuiltValue()
abstract class V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner implements Built<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner, V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'mandatory')
  bool? get mandatory;

  @BuiltValueField(wireName: r'type')
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum? get type;
  // enum typeEnum {  text,  number,  };

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner._();

  factory V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner([void updates(V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder b)]) = _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner> get serializer => _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerSerializer();
}

class _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerSerializer implements PrimitiveSerializer<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner> {
  @override
  final Iterable<Type> types = const [V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner, _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner];

  @override
  final String wireName = r'V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner object, {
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
        specifiedType: const FullType(V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder result,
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
            specifiedType: const FullType(V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum),
          ) as V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum;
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
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder();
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

class V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'text')
  static const V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum text = _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_text;
  @BuiltValueEnumConst(wireName: r'number')
  static const V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum number = _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_number;

  static Serializer<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum> get serializer => _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumSerializer;

  const V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum._(String name): super(name);

  static BuiltSet<V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum> get values => _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumValues;
  static V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum valueOf(String name) => _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumValueOf(name);
}

