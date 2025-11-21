// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_mobile_home_page_get200_response_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffMobileHomePageGet200ResponseInner
    extends V1BffMobileHomePageGet200ResponseInner {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final V1BffMobileHomePageGet200ResponseInnerOrganization? organization;

  factory _$V1BffMobileHomePageGet200ResponseInner(
          [void Function(V1BffMobileHomePageGet200ResponseInnerBuilder)?
              updates]) =>
      (new V1BffMobileHomePageGet200ResponseInnerBuilder()..update(updates))
          ._build();

  _$V1BffMobileHomePageGet200ResponseInner._(
      {this.id, this.name, this.organization})
      : super._();

  @override
  V1BffMobileHomePageGet200ResponseInner rebuild(
          void Function(V1BffMobileHomePageGet200ResponseInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1BffMobileHomePageGet200ResponseInnerBuilder toBuilder() =>
      new V1BffMobileHomePageGet200ResponseInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1BffMobileHomePageGet200ResponseInner &&
        id == other.id &&
        name == other.name &&
        organization == other.organization;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, organization.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1BffMobileHomePageGet200ResponseInner')
          ..add('id', id)
          ..add('name', name)
          ..add('organization', organization))
        .toString();
  }
}

class V1BffMobileHomePageGet200ResponseInnerBuilder
    implements
        Builder<V1BffMobileHomePageGet200ResponseInner,
            V1BffMobileHomePageGet200ResponseInnerBuilder> {
  _$V1BffMobileHomePageGet200ResponseInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder? _organization;
  V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder get organization =>
      _$this._organization ??=
          new V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder();
  set organization(
          V1BffMobileHomePageGet200ResponseInnerOrganizationBuilder?
              organization) =>
      _$this._organization = organization;

  V1BffMobileHomePageGet200ResponseInnerBuilder() {
    V1BffMobileHomePageGet200ResponseInner._defaults(this);
  }

  V1BffMobileHomePageGet200ResponseInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _organization = $v.organization?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1BffMobileHomePageGet200ResponseInner other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1BffMobileHomePageGet200ResponseInner;
  }

  @override
  void update(
      void Function(V1BffMobileHomePageGet200ResponseInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffMobileHomePageGet200ResponseInner build() => _build();

  _$V1BffMobileHomePageGet200ResponseInner _build() {
    _$V1BffMobileHomePageGet200ResponseInner _$result;
    try {
      _$result = _$v ??
          new _$V1BffMobileHomePageGet200ResponseInner._(
            id: id,
            name: name,
            organization: _organization?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'organization';
        _organization?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1BffMobileHomePageGet200ResponseInner',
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
