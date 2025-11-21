// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_organizations_organization_id_projects_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1OrganizationsOrganizationIdProjectsPostRequest
    extends V1OrganizationsOrganizationIdProjectsPostRequest {
  @override
  final String? name;

  factory _$V1OrganizationsOrganizationIdProjectsPostRequest(
          [void Function(
                  V1OrganizationsOrganizationIdProjectsPostRequestBuilder)?
              updates]) =>
      (new V1OrganizationsOrganizationIdProjectsPostRequestBuilder()
            ..update(updates))
          ._build();

  _$V1OrganizationsOrganizationIdProjectsPostRequest._({this.name}) : super._();

  @override
  V1OrganizationsOrganizationIdProjectsPostRequest rebuild(
          void Function(V1OrganizationsOrganizationIdProjectsPostRequestBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1OrganizationsOrganizationIdProjectsPostRequestBuilder toBuilder() =>
      new V1OrganizationsOrganizationIdProjectsPostRequestBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1OrganizationsOrganizationIdProjectsPostRequest &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1OrganizationsOrganizationIdProjectsPostRequest')
          ..add('name', name))
        .toString();
  }
}

class V1OrganizationsOrganizationIdProjectsPostRequestBuilder
    implements
        Builder<V1OrganizationsOrganizationIdProjectsPostRequest,
            V1OrganizationsOrganizationIdProjectsPostRequestBuilder> {
  _$V1OrganizationsOrganizationIdProjectsPostRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  V1OrganizationsOrganizationIdProjectsPostRequestBuilder() {
    V1OrganizationsOrganizationIdProjectsPostRequest._defaults(this);
  }

  V1OrganizationsOrganizationIdProjectsPostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1OrganizationsOrganizationIdProjectsPostRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1OrganizationsOrganizationIdProjectsPostRequest;
  }

  @override
  void update(
      void Function(V1OrganizationsOrganizationIdProjectsPostRequestBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1OrganizationsOrganizationIdProjectsPostRequest build() => _build();

  _$V1OrganizationsOrganizationIdProjectsPostRequest _build() {
    final _$result = _$v ??
        new _$V1OrganizationsOrganizationIdProjectsPostRequest._(
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
