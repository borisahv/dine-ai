//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_mobile_home_page_get200_response_inner_organization.g.dart';

/// V1BffMobileHomePageGet200ResponseInnerOrganization
///
/// Properties:
/// * [id] 
/// * [name] 
@BuiltValue()
abstract class V1BffMobileHomePageGet200ResponseInnerOrganization implements Built<V1BffMobileHomePageGet200ResponseInnerOrganization, V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  V1BffMobileHomePageGet200ResponseInnerOrganization._();

  factory V1BffMobileHomePageGet200ResponseInnerOrganization([void updates(V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder b)]) = _$V1BffMobileHomePageGet200ResponseInnerOrganization;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffMobileHomePageGet200ResponseInnerOrganization> get serializer => _$V1BffMobileHomePageGet200ResponseInnerOrganizationSerializer();
}

class _$V1BffMobileHomePageGet200ResponseInnerOrganizationSerializer implements PrimitiveSerializer<V1BffMobileHomePageGet200ResponseInnerOrganization> {
  @override
  final Iterable<Type> types = const [V1BffMobileHomePageGet200ResponseInnerOrganization, _$V1BffMobileHomePageGet200ResponseInnerOrganization];

  @override
  final String wireName = r'V1BffMobileHomePageGet200ResponseInnerOrganization';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffMobileHomePageGet200ResponseInnerOrganization object, {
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
    V1BffMobileHomePageGet200ResponseInnerOrganization object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder result,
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
  V1BffMobileHomePageGet200ResponseInnerOrganization deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder();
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

