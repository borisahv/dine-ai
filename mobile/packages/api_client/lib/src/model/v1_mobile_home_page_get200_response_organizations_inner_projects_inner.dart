//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_mobile_home_page_get200_response_organizations_inner_projects_inner.g.dart';

/// V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner
///
/// Properties:
/// * [id] 
/// * [name] 
@BuiltValue()
abstract class V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner implements Built<V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner, V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner._();

  factory V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner([void updates(V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder b)]) = _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner> get serializer => _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerSerializer();
}

class _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerSerializer implements PrimitiveSerializer<V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner> {
  @override
  final Iterable<Type> types = const [V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner, _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner];

  @override
  final String wireName = r'V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner object, {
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
    V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder result,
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
  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder();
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

