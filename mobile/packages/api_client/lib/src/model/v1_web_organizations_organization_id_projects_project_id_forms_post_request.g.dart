// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_web_organizations_organization_id_projects_project_id_forms_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
    extends V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest {
  @override
  final String? name;
  @override
  final BuiltList<
          V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>?
      fields;

  factory _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest(
          [void Function(
                  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder)?
              updates]) =>
      (new V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder()
            ..update(updates))
          ._build();

  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest._(
      {this.name, this.fields})
      : super._();

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest rebuild(
          void Function(
                  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder
      toBuilder() =>
          new V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest &&
        name == other.name &&
        fields == other.fields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, fields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest')
          ..add('name', name)
          ..add('fields', fields))
        .toString();
  }
}

class V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder
    implements
        Builder<
            V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest,
            V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder> {
  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<
          V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>?
      _fields;
  ListBuilder<
          V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>
      get fields => _$this._fields ??= new ListBuilder<
          V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>();
  set fields(
          ListBuilder<
                  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>?
              fields) =>
      _$this._fields = fields;

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder() {
    V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest._defaults(
        this);
  }

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _fields = $v.fields?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest;
  }

  @override
  void update(
      void Function(
              V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest build() =>
      _build();

  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest _build() {
    _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
        _$result;
    try {
      _$result = _$v ??
          new _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
              ._(
            name: name,
            fields: _fields?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fields';
        _fields?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest',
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
