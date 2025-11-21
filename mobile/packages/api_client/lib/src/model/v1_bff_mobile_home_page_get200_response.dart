//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/v1_bff_mobile_home_page_get200_response_organizations_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_mobile_home_page_get200_response.g.dart';

/// V1BffMobileHomePageGet200Response
///
/// Properties:
/// * [organizations] 
@BuiltValue()
abstract class V1BffMobileHomePageGet200Response implements Built<V1BffMobileHomePageGet200Response, V1BffMobileHomePageGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'organizations')
  BuiltList<V1BffMobileHomePageGet200ResponseOrganizationsInner>? get organizations;

  V1BffMobileHomePageGet200Response._();

  factory V1BffMobileHomePageGet200Response([void updates(V1BffMobileHomePageGet200ResponseBuilder b)]) = _$V1BffMobileHomePageGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffMobileHomePageGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffMobileHomePageGet200Response> get serializer => _$V1BffMobileHomePageGet200ResponseSerializer();
}

class _$V1BffMobileHomePageGet200ResponseSerializer implements PrimitiveSerializer<V1BffMobileHomePageGet200Response> {
  @override
  final Iterable<Type> types = const [V1BffMobileHomePageGet200Response, _$V1BffMobileHomePageGet200Response];

  @override
  final String wireName = r'V1BffMobileHomePageGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffMobileHomePageGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.organizations != null) {
      yield r'organizations';
      yield serializers.serialize(
        object.organizations,
        specifiedType: const FullType(BuiltList, [FullType(V1BffMobileHomePageGet200ResponseOrganizationsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1BffMobileHomePageGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffMobileHomePageGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'organizations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(V1BffMobileHomePageGet200ResponseOrganizationsInner)]),
          ) as BuiltList<V1BffMobileHomePageGet200ResponseOrganizationsInner>;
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
  V1BffMobileHomePageGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffMobileHomePageGet200ResponseBuilder();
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

