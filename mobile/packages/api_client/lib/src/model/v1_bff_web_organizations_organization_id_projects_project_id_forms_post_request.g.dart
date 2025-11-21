// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_web_organizations_organization_id_projects_project_id_forms_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
    extends V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest {
  @override
  final String? name;
  @override
  final BuiltList<
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>?
      fields;

  factory _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest(
          [void Function(
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder)?
              updates]) =>
      (new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder()
            ..update(updates))
          ._build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest._(
      {this.name, this.fields})
      : super._();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest rebuild(
          void Function(
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder
      toBuilder() =>
          new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest &&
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
            r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest')
          ..add('name', name)
          ..add('fields', fields))
        .toString();
  }
}

class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder
    implements
        Builder<
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest,
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder> {
  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>?
      _fields;
  ListBuilder<
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>
      get fields => _$this._fields ??= new ListBuilder<
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>();
  set fields(
          ListBuilder<
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner>?
              fields) =>
      _$this._fields = fields;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder() {
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
        ._defaults(this);
  }

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder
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
      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest;
  }

  @override
  void update(
      void Function(
              V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
      build() => _build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
      _build() {
    _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
        _$result;
    try {
      _$result = _$v ??
          new _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest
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
            r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequest',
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
