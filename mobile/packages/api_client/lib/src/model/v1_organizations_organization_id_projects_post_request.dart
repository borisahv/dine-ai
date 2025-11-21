//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_organizations_organization_id_projects_post_request.g.dart';

/// V1OrganizationsOrganizationIdProjectsPostRequest
///
/// Properties:
/// * [name] 
@BuiltValue()
abstract class V1OrganizationsOrganizationIdProjectsPostRequest implements Built<V1OrganizationsOrganizationIdProjectsPostRequest, V1OrganizationsOrganizationIdProjectsPostRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  V1OrganizationsOrganizationIdProjectsPostRequest._();

  factory V1OrganizationsOrganizationIdProjectsPostRequest([void updates(V1OrganizationsOrganizationIdProjectsPostRequestBuilder b)]) = _$V1OrganizationsOrganizationIdProjectsPostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1OrganizationsOrganizationIdProjectsPostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1OrganizationsOrganizationIdProjectsPostRequest> get serializer => _$V1OrganizationsOrganizationIdProjectsPostRequestSerializer();
}

class _$V1OrganizationsOrganizationIdProjectsPostRequestSerializer implements PrimitiveSerializer<V1OrganizationsOrganizationIdProjectsPostRequest> {
  @override
  final Iterable<Type> types = const [V1OrganizationsOrganizationIdProjectsPostRequest, _$V1OrganizationsOrganizationIdProjectsPostRequest];

  @override
  final String wireName = r'V1OrganizationsOrganizationIdProjectsPostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1OrganizationsOrganizationIdProjectsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    V1OrganizationsOrganizationIdProjectsPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1OrganizationsOrganizationIdProjectsPostRequestBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1OrganizationsOrganizationIdProjectsPostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1OrganizationsOrganizationIdProjectsPostRequestBuilder();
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

