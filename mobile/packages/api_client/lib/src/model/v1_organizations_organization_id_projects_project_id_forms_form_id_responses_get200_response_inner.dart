//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response_submitted_by.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_organizations_organization_id_projects_project_id_forms_form_id_responses_get200_response_inner.g.dart';

/// V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
///
/// Properties:
/// * [id] 
/// * [submittedBy] 
/// * [createdAt] 
/// * [updatedAt] 
@BuiltValue()
abstract class V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner implements Built<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner, V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'submittedBy')
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy? get submittedBy;

  @BuiltValueField(wireName: r'createdAt')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updatedAt')
  DateTime? get updatedAt;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner._();

  factory V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner([void updates(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder b)]) = _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner> get serializer => _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSerializer();
}

class _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSerializer implements PrimitiveSerializer<V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner> {
  @override
  final Iterable<Type> types = const [V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner, _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner];

  @override
  final String wireName = r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.submittedBy != null) {
      yield r'submittedBy';
      yield serializers.serialize(
        object.submittedBy,
        specifiedType: const FullType(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy),
      );
    }
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updatedAt';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder result,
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
        case r'submittedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy),
          ) as V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy;
          result.submittedBy.replace(valueDes);
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder();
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

