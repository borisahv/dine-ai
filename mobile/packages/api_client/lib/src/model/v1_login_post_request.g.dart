// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_login_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1LoginPostRequest extends V1LoginPostRequest {
  @override
  final String? email;
  @override
  final String? password;

  factory _$V1LoginPostRequest(
          [void Function(V1LoginPostRequestBuilder)? updates]) =>
      (new V1LoginPostRequestBuilder()..update(updates))._build();

  _$V1LoginPostRequest._({this.email, this.password}) : super._();

  @override
  V1LoginPostRequest rebuild(
          void Function(V1LoginPostRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1LoginPostRequestBuilder toBuilder() =>
      new V1LoginPostRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1LoginPostRequest &&
        email == other.email &&
        password == other.password;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'V1LoginPostRequest')
          ..add('email', email)
          ..add('password', password))
        .toString();
  }
}

class V1LoginPostRequestBuilder
    implements Builder<V1LoginPostRequest, V1LoginPostRequestBuilder> {
  _$V1LoginPostRequest? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  V1LoginPostRequestBuilder() {
    V1LoginPostRequest._defaults(this);
  }

  V1LoginPostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _password = $v.password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1LoginPostRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1LoginPostRequest;
  }

  @override
  void update(void Function(V1LoginPostRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  V1LoginPostRequest build() => _build();

  _$V1LoginPostRequest _build() {
    final _$result = _$v ??
        new _$V1LoginPostRequest._(
          email: email,
          password: password,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
