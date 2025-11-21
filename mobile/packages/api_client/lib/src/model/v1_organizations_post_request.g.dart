// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_organizations_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1OrganizationsPostRequest extends V1OrganizationsPostRequest {
  @override
  final String? name;

  factory _$V1OrganizationsPostRequest(
          [void Function(V1OrganizationsPostRequestBuilder)? updates]) =>
      (new V1OrganizationsPostRequestBuilder()..update(updates))._build();

  _$V1OrganizationsPostRequest._({this.name}) : super._();

  @override
  V1OrganizationsPostRequest rebuild(
          void Function(V1OrganizationsPostRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1OrganizationsPostRequestBuilder toBuilder() =>
      new V1OrganizationsPostRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1OrganizationsPostRequest && name == other.name;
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
    return (newBuiltValueToStringHelper(r'V1OrganizationsPostRequest')
          ..add('name', name))
        .toString();
  }
}

class V1OrganizationsPostRequestBuilder
    implements
        Builder<V1OrganizationsPostRequest, V1OrganizationsPostRequestBuilder> {
  _$V1OrganizationsPostRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  V1OrganizationsPostRequestBuilder() {
    V1OrganizationsPostRequest._defaults(this);
  }

  V1OrganizationsPostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1OrganizationsPostRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1OrganizationsPostRequest;
  }

  @override
  void update(void Function(V1OrganizationsPostRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  V1OrganizationsPostRequest build() => _build();

  _$V1OrganizationsPostRequest _build() {
    final _$result = _$v ??
        new _$V1OrganizationsPostRequest._(
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
