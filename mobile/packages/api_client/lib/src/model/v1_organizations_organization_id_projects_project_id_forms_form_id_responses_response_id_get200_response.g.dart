// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
    extends V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedBy?
      submittedBy;
  @override
  final BuiltList<
          V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner>?
      fields;

  factory _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response(
          [void Function(
                  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder)?
              updates]) =>
      (new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder()
            ..update(updates))
          ._build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response._(
      {this.createdAt, this.updatedAt, this.submittedBy, this.fields})
      : super._();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
      rebuild(
              void Function(
                      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder
      toBuilder() =>
          new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        submittedBy == other.submittedBy &&
        fields == other.fields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, submittedBy.hashCode);
    _$hash = $jc(_$hash, fields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('submittedBy', submittedBy)
          ..add('fields', fields))
        .toString();
  }
}

class V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder
    implements
        Builder<
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response,
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder> {
  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response?
      _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder?
      _submittedBy;
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder
      get submittedBy => _$this._submittedBy ??=
          new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder();
  set submittedBy(
          V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseSubmittedByBuilder?
              submittedBy) =>
      _$this._submittedBy = submittedBy;

  ListBuilder<
          V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner>?
      _fields;
  ListBuilder<
          V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner>
      get fields => _$this._fields ??= new ListBuilder<
          V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner>();
  set fields(
          ListBuilder<
                  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner>?
              fields) =>
      _$this._fields = fields;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder() {
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
        ._defaults(this);
  }

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _submittedBy = $v.submittedBy?.toBuilder();
      _fields = $v.fields?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response;
  }

  @override
  void update(
      void Function(
              V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
      build() => _build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
      _build() {
    _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
        _$result;
    try {
      _$result = _$v ??
          new _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response
              ._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            submittedBy: _submittedBy?.build(),
            fields: _fields?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'submittedBy';
        _submittedBy?.build();
        _$failedField = 'fields';
        _fields?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200Response',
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
