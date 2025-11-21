// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_organizations_organization_id_projects_project_id_forms_form_id_responses_get200_response_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
    extends V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner {
  @override
  final String? id;
  @override
  final V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy?
      submittedBy;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  factory _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner(
          [void Function(
                  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder)?
              updates]) =>
      (new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder()
            ..update(updates))
          ._build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner._(
      {this.id, this.submittedBy, this.createdAt, this.updatedAt})
      : super._();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
      rebuild(
              void Function(
                      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder
      toBuilder() =>
          new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner &&
        id == other.id &&
        submittedBy == other.submittedBy &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, submittedBy.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner')
          ..add('id', id)
          ..add('submittedBy', submittedBy)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder
    implements
        Builder<
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner,
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder> {
  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner?
      _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder?
      _submittedBy;
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder
      get submittedBy => _$this._submittedBy ??=
          new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder();
  set submittedBy(
          V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder?
              submittedBy) =>
      _$this._submittedBy = submittedBy;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder() {
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
        ._defaults(this);
  }

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _submittedBy = $v.submittedBy?.toBuilder();
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner;
  }

  @override
  void update(
      void Function(
              V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
      build() => _build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
      _build() {
    _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
        _$result;
    try {
      _$result = _$v ??
          new _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
              ._(
            id: id,
            submittedBy: _submittedBy?.build(),
            createdAt: createdAt,
            updatedAt: updatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'submittedBy';
        _submittedBy?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
