// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response_submitted_by.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy
    extends V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy {
  @override
  final String? id;
  @override
  final String? firstName;
  @override
  final String? lastName;

  factory _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy(
          [void Function(
                  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder)?
              updates]) =>
      (new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder()
            ..update(updates))
          ._build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy._(
      {this.id, this.firstName, this.lastName})
      : super._();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy
      rebuild(
              void Function(
                      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder
      toBuilder() =>
          new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy &&
        id == other.id &&
        firstName == other.firstName &&
        lastName == other.lastName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, firstName.hashCode);
    _$hash = $jc(_$hash, lastName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy')
          ..add('id', id)
          ..add('firstName', firstName)
          ..add('lastName', lastName))
        .toString();
  }
}

class V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder
    implements
        Builder<
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy,
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder> {
  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy?
      _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _firstName;
  String? get firstName => _$this._firstName;
  set firstName(String? firstName) => _$this._firstName = firstName;

  String? _lastName;
  String? get lastName => _$this._lastName;
  set lastName(String? lastName) => _$this._lastName = lastName;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder() {
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy
        ._defaults(this);
  }

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _firstName = $v.firstName;
      _lastName = $v.lastName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy;
  }

  @override
  void update(
      void Function(
              V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy
      build() => _build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy
      _build() {
    final _$result = _$v ??
        new _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy
            ._(
          id: id,
          firstName: firstName,
          lastName: lastName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
