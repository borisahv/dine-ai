// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_web_organizations_organization_id_projects_project_id_forms_form_id_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
    extends V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final BuiltList<
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner>?
      fields;

  factory _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response(
          [void Function(
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder)?
              updates]) =>
      (new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder()
            ..update(updates))
          ._build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response._(
      {this.id, this.name, this.fields})
      : super._();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
      rebuild(
              void Function(
                      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder
      toBuilder() =>
          new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response &&
        id == other.id &&
        name == other.name &&
        fields == other.fields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, fields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response')
          ..add('id', id)
          ..add('name', name)
          ..add('fields', fields))
        .toString();
  }
}

class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder
    implements
        Builder<
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response,
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder> {
  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response?
      _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner>?
      _fields;
  ListBuilder<
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner>
      get fields => _$this._fields ??= new ListBuilder<
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner>();
  set fields(
          ListBuilder<
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner>?
              fields) =>
      _$this._fields = fields;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder() {
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
        ._defaults(this);
  }

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _fields = $v.fields?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response;
  }

  @override
  void update(
      void Function(
              V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
      build() => _build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
      _build() {
    _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
        _$result;
    try {
      _$result = _$v ??
          new _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response
              ._(
            id: id,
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
            r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200Response',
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
