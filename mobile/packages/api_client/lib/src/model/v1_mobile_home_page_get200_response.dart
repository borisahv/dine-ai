//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/v1_mobile_home_page_get200_response_organizations_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_mobile_home_page_get200_response.g.dart';

/// V1MobileHomePageGet200Response
///
/// Properties:
/// * [organizations] 
@BuiltValue()
abstract class V1MobileHomePageGet200Response implements Built<V1MobileHomePageGet200Response, V1MobileHomePageGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'organizations')
  BuiltList<V1MobileHomePageGet200ResponseOrganizationsInner>? get organizations;

  V1MobileHomePageGet200Response._();

  factory V1MobileHomePageGet200Response([void updates(V1MobileHomePageGet200ResponseBuilder b)]) = _$V1MobileHomePageGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1MobileHomePageGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1MobileHomePageGet200Response> get serializer => _$V1MobileHomePageGet200ResponseSerializer();
}

class _$V1MobileHomePageGet200ResponseSerializer implements PrimitiveSerializer<V1MobileHomePageGet200Response> {
  @override
  final Iterable<Type> types = const [V1MobileHomePageGet200Response, _$V1MobileHomePageGet200Response];

  @override
  final String wireName = r'V1MobileHomePageGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1MobileHomePageGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.organizations != null) {
      yield r'organizations';
      yield serializers.serialize(
        object.organizations,
        specifiedType: const FullType(BuiltList, [FullType(V1MobileHomePageGet200ResponseOrganizationsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1MobileHomePageGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1MobileHomePageGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'organizations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(V1MobileHomePageGet200ResponseOrganizationsInner)]),
          ) as BuiltList<V1MobileHomePageGet200ResponseOrganizationsInner>;
          result.organizations.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1MobileHomePageGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1MobileHomePageGet200ResponseBuilder();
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

