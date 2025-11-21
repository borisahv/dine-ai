// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_mobile_home_page_get200_response_projects_inner_organization.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization
    extends V1BffMobileHomePageGet200ResponseProjectsInnerOrganization {
  @override
  final String? id;
  @override
  final String? name;

  factory _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization(
          [void Function(
                  V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder)?
              updates]) =>
      (new V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder()
            ..update(updates))
          ._build();

  _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization._(
      {this.id, this.name})
      : super._();

  @override
  V1BffMobileHomePageGet200ResponseProjectsInnerOrganization rebuild(
          void Function(
                  V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder
      toBuilder() =>
          new V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1BffMobileHomePageGet200ResponseProjectsInnerOrganization &&
        id == other.id &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1BffMobileHomePageGet200ResponseProjectsInnerOrganization')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder
    implements
        Builder<V1BffMobileHomePageGet200ResponseProjectsInnerOrganization,
            V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder> {
  _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder() {
    V1BffMobileHomePageGet200ResponseProjectsInnerOrganization._defaults(this);
  }

  V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1BffMobileHomePageGet200ResponseProjectsInnerOrganization other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization;
  }

  @override
  void update(
      void Function(
              V1BffMobileHomePageGet200ResponseProjectsInnerOrganizationBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffMobileHomePageGet200ResponseProjectsInnerOrganization build() =>
      _build();

  _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization _build() {
    final _$result = _$v ??
        new _$V1BffMobileHomePageGet200ResponseProjectsInnerOrganization._(
          id: id,
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
