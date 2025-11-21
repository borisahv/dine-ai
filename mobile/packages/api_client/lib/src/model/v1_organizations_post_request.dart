//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_organizations_post_request.g.dart';

/// V1OrganizationsPostRequest
///
/// Properties:
/// * [name] 
/// * [description] 
@BuiltValue()
abstract class V1OrganizationsPostRequest implements Built<V1OrganizationsPostRequest, V1OrganizationsPostRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'description')
  String? get description;

  V1OrganizationsPostRequest._();

  factory V1OrganizationsPostRequest([void updates(V1OrganizationsPostRequestBuilder b)]) = _$V1OrganizationsPostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1OrganizationsPostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1OrganizationsPostRequest> get serializer => _$V1OrganizationsPostRequestSerializer();
}

class _$V1OrganizationsPostRequestSerializer implements PrimitiveSerializer<V1OrganizationsPostRequest> {
  @override
  final Iterable<Type> types = const [V1OrganizationsPostRequest, _$V1OrganizationsPostRequest];

  @override
  final String wireName = r'V1OrganizationsPostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1OrganizationsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1OrganizationsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1OrganizationsPostRequestBuilder result,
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
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1OrganizationsPostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1OrganizationsPostRequestBuilder();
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

