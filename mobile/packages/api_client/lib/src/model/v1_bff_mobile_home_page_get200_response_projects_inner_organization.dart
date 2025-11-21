//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_mobile_home_page_get200_response_projects_inner_organization.g.dart';

/// V1BffMobileHomePageGet200ResponseProjectsInnerOrganization
///
/// Properties:
/// * [id] 
/// * [name] 
@BuiltValue()
abstract class V1BffMobileHomePageGet200ResponseProjectsInnerOrganization implements Built<V1BffMobileHomePageGet200ResponseProjectsInnerOrganization, V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  V1BffMobileHomePageGet200ResponseProjectsInnerOrganization._();

  factory V1BffMobileHomePageGet200ResponseProjectsInnerOrganization([void updates(V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder b)]) = _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffMobileHomePageGet200ResponseProjectsInnerOrganization> get serializer => _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationSerializer();
}

class _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationSerializer implements PrimitiveSerializer<V1BffMobileHomePageGet200ResponseProjectsInnerOrganization> {
  @override
  final Iterable<Type> types = const [V1BffMobileHomePageGet200ResponseProjectsInnerOrganization, _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization];

  @override
  final String wireName = r'V1BffMobileHomePageGet200ResponseProjectsInnerOrganization';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffMobileHomePageGet200ResponseProjectsInnerOrganization object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    V1BffMobileHomePageGet200ResponseProjectsInnerOrganization object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1BffMobileHomePageGet200ResponseProjectsInnerOrganization deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder();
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

