//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_organizations_organization_id_projects_project_id_forms_form_id_responses_post_request_inner.g.dart';

/// V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
///
/// Properties:
/// * [id] 
/// * [intValues] 
/// * [textValues] 
@BuiltValue()
abstract class V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner implements Built<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner, V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'intValues')
  BuiltList<int>? get intValues;

  @BuiltValueField(wireName: r'textValues')
  BuiltList<String>? get textValues;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner._();

  factory V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner([void updates(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder b)]) = _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner> get serializer => _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerSerializer();
}

class _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerSerializer implements PrimitiveSerializer<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner> {
  @override
  final Iterable<Type> types = const [V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner, _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner];

  @override
  final String wireName = r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.intValues != null) {
      yield r'intValues';
      yield serializers.serialize(
        object.intValues,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    if (object.textValues != null) {
      yield r'textValues';
      yield serializers.serialize(
        object.textValues,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder result,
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
        case r'intValues':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.intValues.replace(valueDes);
          break;
        case r'textValues':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.textValues.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder();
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

