// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_web_organizations_organization_id_projects_project_id_forms_get200_response_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
    extends V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner {
  @override
  final String? name;
  @override
  final String? id;

  factory _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner(
          [void Function(
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder)?
              updates]) =>
      (new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder()
            ..update(updates))
          ._build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner._(
      {this.name, this.id})
      : super._();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
      rebuild(
              void Function(
                      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder
      toBuilder() =>
          new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner &&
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
            r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner')
          ..add('name', name)
          ..add('id', id))
        .toString();
  }
}

class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder
    implements
        Builder<
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner,
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder> {
  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner?
      _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder() {
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
        ._defaults(this);
  }

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder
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
      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner;
  }

  @override
  void update(
      void Function(
              V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
      build() => _build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
      _build() {
    final _$result = _$v ??
        new _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsGet200ResponseInner
            ._(
          name: name,
          id: id,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
