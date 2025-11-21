// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_web_organizations_organization_id_projects_project_id_forms_post200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
    extends V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response {
  @override
  final String? id;

  factory _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response(
          [void Function(
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder)?
              updates]) =>
      (new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder()
            ..update(updates))
          ._build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response._(
      {this.id})
      : super._();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response rebuild(
          void Function(
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder
      toBuilder() =>
          new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response &&
        id == other.id;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response')
          ..add('id', id))
        .toString();
  }
}

class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder
    implements
        Builder<
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response,
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder> {
  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response?
      _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder() {
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
        ._defaults(this);
  }

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response;
  }

  @override
  void update(
      void Function(
              V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
      build() => _build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
      _build() {
    final _$result = _$v ??
        new _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
            ._(
          id: id,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
