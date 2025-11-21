// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_mobile_home_page_get200_response_organizations_inner_projects_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner
    extends V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner {
  @override
  final String? id;
  @override
  final String? name;

  factory _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner(
          [void Function(
                  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder)?
              updates]) =>
      (new V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder()
            ..update(updates))
          ._build();

  _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner._(
      {this.id, this.name})
      : super._();

  @override
  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner rebuild(
          void Function(
                  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder
      toBuilder() =>
          new V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner &&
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
            r'V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder
    implements
        Builder<V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner,
            V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder> {
  _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder() {
    V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner._defaults(
        this);
  }

  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder
      get _$this {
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
      V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner;
  }

  @override
  void update(
      void Function(
              V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner build() =>
      _build();

  _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner _build() {
    final _$result = _$v ??
        new _$V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner._(
          id: id,
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
