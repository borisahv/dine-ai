//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_projects_post_request.g.dart';

/// V1ProjectsPostRequest
///
/// Properties:
/// * [name] 
/// * [organizationId] 
@BuiltValue()
abstract class V1ProjectsPostRequest implements Built<V1ProjectsPostRequest, V1ProjectsPostRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'organizationId')
  String? get organizationId;

  V1ProjectsPostRequest._();

  factory V1ProjectsPostRequest([void updates(V1ProjectsPostRequestBuilder b)]) = _$V1ProjectsPostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1ProjectsPostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1ProjectsPostRequest> get serializer => _$V1ProjectsPostRequestSerializer();
}

class _$V1ProjectsPostRequestSerializer implements PrimitiveSerializer<V1ProjectsPostRequest> {
  @override
  final Iterable<Type> types = const [V1ProjectsPostRequest, _$V1ProjectsPostRequest];

  @override
  final String wireName = r'V1ProjectsPostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1ProjectsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.organizationId != null) {
      yield r'organizationId';
      yield serializers.serialize(
        object.organizationId,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1ProjectsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1ProjectsPostRequestBuilder result,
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
        case r'organizationId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.organizationId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1ProjectsPostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1ProjectsPostRequestBuilder();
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

