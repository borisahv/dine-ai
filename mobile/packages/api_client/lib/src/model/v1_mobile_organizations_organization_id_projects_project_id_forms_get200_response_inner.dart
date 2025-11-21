//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_mobile_organizations_organization_id_projects_project_id_forms_get200_response_inner.g.dart';

/// V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
///
/// Properties:
/// * [name] 
/// * [id] 
@BuiltValue()
abstract class V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner implements Built<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner, V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'id')
  String? get id;

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner._();

  factory V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner([void updates(V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder b)]) = _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner> get serializer => _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerSerializer();
}

class _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerSerializer implements PrimitiveSerializer<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner> {
  @override
  final Iterable<Type> types = const [V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner, _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner];

  @override
  final String wireName = r'V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner object, {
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
    V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder result,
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
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder();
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

