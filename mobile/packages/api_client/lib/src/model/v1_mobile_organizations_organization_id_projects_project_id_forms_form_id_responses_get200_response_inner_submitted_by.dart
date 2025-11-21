//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'v1_mobile_organizations_organization_id_projects_project_id_forms_form_id_responses_get200_response_inner_submitted_by.g.dart';

/// V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy
///
/// Properties:
/// * [id] 
/// * [firstName] 
/// * [lastName] 
@BuiltValue()
abstract class V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy implements Built<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy, V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'firstName')
  String? get firstName;

  @BuiltValueField(wireName: r'lastName')
  String? get lastName;

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy._();

  factory V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy([void updates(V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder b)]) = _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy> get serializer => _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBySerializer();
}

class _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBySerializer implements PrimitiveSerializer<V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy> {
  @override
  final Iterable<Type> types = const [V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy, _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy];

  @override
  final String wireName = r'V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.firstName != null) {
      yield r'firstName';
      yield serializers.serialize(
        object.firstName,
        specifiedType: const FullType(String),
      );
    }
    if (object.lastName != null) {
      yield r'lastName';
      yield serializers.serialize(
        object.lastName,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder result,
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
        case r'firstName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.firstName = valueDes;
          break;
        case r'lastName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.lastName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder();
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

