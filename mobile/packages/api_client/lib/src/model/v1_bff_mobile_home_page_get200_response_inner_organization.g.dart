// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_mobile_home_page_get200_response_inner_organization.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffMobileHomePageGet200ResponseInnerOrganization
    extends V1BffMobileHomePageGet200ResponseInnerOrganization {
  @override
  final String? id;
  @override
  final String? name;

  factory _$V1BffMobileHomePageGet200ResponseInnerOrganization(
          [void Function(
                  V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder)?
              updates]) =>
      (new V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder()
            ..update(updates))
          ._build();

  _$V1BffMobileHomePageGet200ResponseInnerOrganization._({this.id, this.name})
      : super._();

  @override
  V1BffMobileHomePageGet200ResponseInnerOrganization rebuild(
          void Function(
                  V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder toBuilder() =>
      new V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1BffMobileHomePageGet200ResponseInnerOrganization &&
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
            r'V1BffMobileHomePageGet200ResponseInnerOrganization')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder
    implements
        Builder<V1BffMobileHomePageGet200ResponseInnerOrganization,
            V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder> {
  _$V1BffMobileHomePageGet200ResponseInnerOrganization? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder() {
    V1BffMobileHomePageGet200ResponseInnerOrganization._defaults(this);
  }

  V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1BffMobileHomePageGet200ResponseInnerOrganization other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1BffMobileHomePageGet200ResponseInnerOrganization;
  }

  @override
  void update(
      void Function(V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffMobileHomePageGet200ResponseInnerOrganization build() => _build();

  _$V1BffMobileHomePageGet200ResponseInnerOrganization _build() {
    final _$result = _$v ??
        new _$V1BffMobileHomePageGet200ResponseInnerOrganization._(
          id: id,
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
