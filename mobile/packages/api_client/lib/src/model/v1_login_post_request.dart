//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_login_post_request.g.dart';

/// V1LoginPostRequest
///
/// Properties:
/// * [email] 
/// * [password] 
@BuiltValue()
abstract class V1LoginPostRequest implements Built<V1LoginPostRequest, V1LoginPostRequestBuilder> {
  @BuiltValueField(wireName: r'email')
  String? get email;

  @BuiltValueField(wireName: r'password')
  String? get password;

  V1LoginPostRequest._();

  factory V1LoginPostRequest([void updates(V1LoginPostRequestBuilder b)]) = _$V1LoginPostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1LoginPostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1LoginPostRequest> get serializer => _$V1LoginPostRequestSerializer();
}

class _$V1LoginPostRequestSerializer implements PrimitiveSerializer<V1LoginPostRequest> {
  @override
  final Iterable<Type> types = const [V1LoginPostRequest, _$V1LoginPostRequest];

  @override
  final String wireName = r'V1LoginPostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1LoginPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      );
    }
    if (object.password != null) {
      yield r'password';
      yield serializers.serialize(
        object.password,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1LoginPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1LoginPostRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1LoginPostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1LoginPostRequestBuilder();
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

