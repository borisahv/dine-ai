// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_organization.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProjectOrganization extends ProjectOrganization {
  @override
  final String? id;

  factory _$ProjectOrganization(
          [void Function(ProjectOrganizationBuilder)? updates]) =>
      (new ProjectOrganizationBuilder()..update(updates))._build();

  _$ProjectOrganization._({this.id}) : super._();

  @override
  ProjectOrganization rebuild(
          void Function(ProjectOrganizationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProjectOrganizationBuilder toBuilder() =>
      new ProjectOrganizationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProjectOrganization && id == other.id;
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
    return (newBuiltValueToStringHelper(r'ProjectOrganization')..add('id', id))
        .toString();
  }
}

class ProjectOrganizationBuilder
    implements Builder<ProjectOrganization, ProjectOrganizationBuilder> {
  _$ProjectOrganization? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ProjectOrganizationBuilder() {
    ProjectOrganization._defaults(this);
  }

  ProjectOrganizationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProjectOrganization other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ProjectOrganization;
  }

  @override
  void update(void Function(ProjectOrganizationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProjectOrganization build() => _build();

  _$ProjectOrganization _build() {
    final _$result = _$v ??
        new _$ProjectOrganization._(
          id: id,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
