// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_login_post200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1LoginPost200Response extends V1LoginPost200Response {
  @override
  final String? token;

  factory _$V1LoginPost200Response(
          [void Function(V1LoginPost200ResponseBuilder)? updates]) =>
      (new V1LoginPost200ResponseBuilder()..update(updates))._build();

  _$V1LoginPost200Response._({this.token}) : super._();

  @override
  V1LoginPost200Response rebuild(
          void Function(V1LoginPost200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1LoginPost200ResponseBuilder toBuilder() =>
      new V1LoginPost200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1LoginPost200Response && token == other.token;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'V1LoginPost200Response')
          ..add('token', token))
        .toString();
  }
}

class V1LoginPost200ResponseBuilder
    implements Builder<V1LoginPost200Response, V1LoginPost200ResponseBuilder> {
  _$V1LoginPost200Response? _$v;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  V1LoginPost200ResponseBuilder() {
    V1LoginPost200Response._defaults(this);
  }

  V1LoginPost200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _token = $v.token;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1LoginPost200Response other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1LoginPost200Response;
  }

  @override
  void update(void Function(V1LoginPost200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  V1LoginPost200Response build() => _build();

  _$V1LoginPost200Response _build() {
    final _$result = _$v ??
        new _$V1LoginPost200Response._(
          token: token,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
