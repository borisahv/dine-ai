//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'project_organization.g.dart';

/// ProjectOrganization
///
/// Properties:
/// * [id] 
@BuiltValue()
abstract class ProjectOrganization implements Built<ProjectOrganization, ProjectOrganizationBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  ProjectOrganization._();

  factory ProjectOrganization([void updates(ProjectOrganizationBuilder b)]) = _$ProjectOrganization;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProjectOrganizationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProjectOrganization> get serializer => _$ProjectOrganizationSerializer();
}

class _$ProjectOrganizationSerializer implements PrimitiveSerializer<ProjectOrganization> {
  @override
  final Iterable<Type> types = const [ProjectOrganization, _$ProjectOrganization];

  @override
  final String wireName = r'ProjectOrganization';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProjectOrganization object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProjectOrganization object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProjectOrganizationBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProjectOrganization deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProjectOrganizationBuilder();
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

