//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/v1_bff_mobile_home_page_get200_response_organizations_inner_projects_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_bff_mobile_home_page_get200_response_organizations_inner.g.dart';

/// V1BffMobileHomePageGet200ResponseOrganizationsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [projects] 
@BuiltValue()
abstract class V1BffMobileHomePageGet200ResponseOrganizationsInner implements Built<V1BffMobileHomePageGet200ResponseOrganizationsInner, V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'projects')
  BuiltList<V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner>? get projects;

  V1BffMobileHomePageGet200ResponseOrganizationsInner._();

  factory V1BffMobileHomePageGet200ResponseOrganizationsInner([void updates(V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder b)]) = _$V1BffMobileHomePageGet200ResponseOrganizationsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1BffMobileHomePageGet200ResponseOrganizationsInner> get serializer => _$V1BffMobileHomePageGet200ResponseOrganizationsInnerSerializer();
}

class _$V1BffMobileHomePageGet200ResponseOrganizationsInnerSerializer implements PrimitiveSerializer<V1BffMobileHomePageGet200ResponseOrganizationsInner> {
  @override
  final Iterable<Type> types = const [V1BffMobileHomePageGet200ResponseOrganizationsInner, _$V1BffMobileHomePageGet200ResponseOrganizationsInner];

  @override
  final String wireName = r'V1BffMobileHomePageGet200ResponseOrganizationsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1BffMobileHomePageGet200ResponseOrganizationsInner object, {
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
        specifiedType: const FullType(BuiltList, [FullType(V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1BffMobileHomePageGet200ResponseOrganizationsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder result,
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
            specifiedType: const FullType(BuiltList, [FullType(V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner)]),
          ) as BuiltList<V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner>;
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
  V1BffMobileHomePageGet200ResponseOrganizationsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder();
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

