// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_mobile_home_page_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1MobileHomePageGet200Response extends V1MobileHomePageGet200Response {
  @override
  final BuiltList<V1MobileHomePageGet200ResponseOrganizationsInner>?
      organizations;

  factory _$V1MobileHomePageGet200Response(
          [void Function(V1MobileHomePageGet200ResponseBuilder)? updates]) =>
      (new V1MobileHomePageGet200ResponseBuilder()..update(updates))._build();

  _$V1MobileHomePageGet200Response._({this.organizations}) : super._();

  @override
  V1MobileHomePageGet200Response rebuild(
          void Function(V1MobileHomePageGet200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1MobileHomePageGet200ResponseBuilder toBuilder() =>
      new V1MobileHomePageGet200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1MobileHomePageGet200Response &&
        organizations == other.organizations;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, organizations.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'V1MobileHomePageGet200Response')
          ..add('organizations', organizations))
        .toString();
  }
}

class V1MobileHomePageGet200ResponseBuilder
    implements
        Builder<V1MobileHomePageGet200Response,
            V1MobileHomePageGet200ResponseBuilder> {
  _$V1MobileHomePageGet200Response? _$v;

  ListBuilder<V1MobileHomePageGet200ResponseOrganizationsInner>? _organizations;
  ListBuilder<V1MobileHomePageGet200ResponseOrganizationsInner>
      get organizations => _$this._organizations ??=
          new ListBuilder<V1MobileHomePageGet200ResponseOrganizationsInner>();
  set organizations(
          ListBuilder<V1MobileHomePageGet200ResponseOrganizationsInner>?
              organizations) =>
      _$this._organizations = organizations;

  V1MobileHomePageGet200ResponseBuilder() {
    V1MobileHomePageGet200Response._defaults(this);
  }

  V1MobileHomePageGet200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _organizations = $v.organizations?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1MobileHomePageGet200Response other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1MobileHomePageGet200Response;
  }

  @override
  void update(void Function(V1MobileHomePageGet200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  V1MobileHomePageGet200Response build() => _build();

  _$V1MobileHomePageGet200Response _build() {
    _$V1MobileHomePageGet200Response _$result;
    try {
      _$result = _$v ??
          new _$V1MobileHomePageGet200Response._(
            organizations: _organizations?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'organizations';
        _organizations?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1MobileHomePageGet200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
