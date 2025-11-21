//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_login_post200_response.g.dart';

/// V1LoginPost200Response
///
/// Properties:
/// * [token] 
@BuiltValue()
abstract class V1LoginPost200Response implements Built<V1LoginPost200Response, V1LoginPost200ResponseBuilder> {
  @BuiltValueField(wireName: r'token')
  String? get token;

  V1LoginPost200Response._();

  factory V1LoginPost200Response([void updates(V1LoginPost200ResponseBuilder b)]) = _$V1LoginPost200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1LoginPost200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1LoginPost200Response> get serializer => _$V1LoginPost200ResponseSerializer();
}

class _$V1LoginPost200ResponseSerializer implements PrimitiveSerializer<V1LoginPost200Response> {
  @override
  final Iterable<Type> types = const [V1LoginPost200Response, _$V1LoginPost200Response];

  @override
  final String wireName = r'V1LoginPost200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1LoginPost200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.token != null) {
      yield r'token';
      yield serializers.serialize(
        object.token,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1LoginPost200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1LoginPost200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.token = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1LoginPost200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1LoginPost200ResponseBuilder();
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

