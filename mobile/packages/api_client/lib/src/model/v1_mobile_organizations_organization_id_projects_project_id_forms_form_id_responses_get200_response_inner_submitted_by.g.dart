// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_mobile_organizations_organization_id_projects_project_id_forms_form_id_responses_get200_response_inner_submitted_by.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy
    extends V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy {
  @override
  final String? id;
  @override
  final String? firstName;
  @override
  final String? lastName;

  factory _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy(
          [void Function(
                  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder)?
              updates]) =>
      (new V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder()
            ..update(updates))
          ._build();

  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy._(
      {this.id, this.firstName, this.lastName})
      : super._();

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy
      rebuild(
              void Function(
                      V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder
      toBuilder() =>
          new V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy &&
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
            r'V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy')
          ..add('id', id)
          ..add('firstName', firstName)
          ..add('lastName', lastName))
        .toString();
  }
}

class V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder
    implements
        Builder<
            V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy,
            V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder> {
  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy?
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

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder() {
    V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy
        ._defaults(this);
  }

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder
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
      V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy;
  }

  @override
  void update(
      void Function(
              V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy
      build() => _build();

  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy
      _build() {
    final _$result = _$v ??
        new _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy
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
