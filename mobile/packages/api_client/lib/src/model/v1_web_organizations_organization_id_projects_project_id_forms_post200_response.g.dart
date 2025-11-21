// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_web_organizations_organization_id_projects_project_id_forms_post200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
    extends V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response {
  @override
  final String? id;

  factory _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response(
          [void Function(
                  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder)?
              updates]) =>
      (new V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder()
            ..update(updates))
          ._build();

  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response._(
      {this.id})
      : super._();

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response rebuild(
          void Function(
                  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder
      toBuilder() =>
          new V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response &&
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
            r'V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response')
          ..add('id', id))
        .toString();
  }
}

class V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder
    implements
        Builder<
            V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response,
            V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder> {
  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder() {
    V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
        ._defaults(this);
  }

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder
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
      V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response;
  }

  @override
  void update(
      void Function(
              V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200ResponseBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
      build() => _build();

  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
      _build() {
    final _$result = _$v ??
        new _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPost200Response
            ._(
          id: id,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
