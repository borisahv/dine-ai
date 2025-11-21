//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/v1_mobile_home_page_get200_response_organizations_inner_projects_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_mobile_home_page_get200_response_organizations_inner.g.dart';

/// V1MobileHomePageGet200ResponseOrganizationsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [projects] 
@BuiltValue()
abstract class V1MobileHomePageGet200ResponseOrganizationsInner implements Built<V1MobileHomePageGet200ResponseOrganizationsInner, V1MobileHomePageGet200ResponseOrganizationsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'projects')
  BuiltList<V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner>? get projects;

  V1MobileHomePageGet200ResponseOrganizationsInner._();

  factory V1MobileHomePageGet200ResponseOrganizationsInner([void updates(V1MobileHomePageGet200ResponseOrganizationsInnerBuilder b)]) = _$V1MobileHomePageGet200ResponseOrganizationsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1MobileHomePageGet200ResponseOrganizationsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1MobileHomePageGet200ResponseOrganizationsInner> get serializer => _$V1MobileHomePageGet200ResponseOrganizationsInnerSerializer();
}

class _$V1MobileHomePageGet200ResponseOrganizationsInnerSerializer implements PrimitiveSerializer<V1MobileHomePageGet200ResponseOrganizationsInner> {
  @override
  final Iterable<Type> types = const [V1MobileHomePageGet200ResponseOrganizationsInner, _$V1MobileHomePageGet200ResponseOrganizationsInner];

  @override
  final String wireName = r'V1MobileHomePageGet200ResponseOrganizationsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1MobileHomePageGet200ResponseOrganizationsInner object, {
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
    if (object.projects != null) {
      yield r'projects';
      yield serializers.serialize(
        object.projects,
        specifiedType: const FullType(BuiltList, [FullType(V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1MobileHomePageGet200ResponseOrganizationsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1MobileHomePageGet200ResponseOrganizationsInnerBuilder result,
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
        case r'projects':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner)]),
          ) as BuiltList<V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner>;
          result.projects.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1MobileHomePageGet200ResponseOrganizationsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1MobileHomePageGet200ResponseOrganizationsInnerBuilder();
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

