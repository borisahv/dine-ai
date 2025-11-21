// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_mobile_organizations_organization_id_projects_project_id_forms_get200_response_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
    extends V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner {
  @override
  final String? name;
  @override
  final String? id;

  factory _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner(
          [void Function(
                  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder)?
              updates]) =>
      (new V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder()
            ..update(updates))
          ._build();

  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner._(
      {this.name, this.id})
      : super._();

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
      rebuild(
              void Function(
                      V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder
      toBuilder() =>
          new V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner &&
        name == other.name &&
        id == other.id;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner')
          ..add('name', name)
          ..add('id', id))
        .toString();
  }
}

class V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder
    implements
        Builder<
            V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner,
            V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder> {
  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner?
      _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder() {
    V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
        ._defaults(this);
  }

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner;
  }

  @override
  void update(
      void Function(
              V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
      build() => _build();

  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
      _build() {
    final _$result = _$v ??
        new _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
            ._(
          name: name,
          id: id,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
