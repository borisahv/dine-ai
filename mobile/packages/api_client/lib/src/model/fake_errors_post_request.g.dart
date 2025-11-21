// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fake_errors_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FakeErrorsPostRequest extends FakeErrorsPostRequest {
  @override
  final String? email;
  @override
  final String? password;

  factory _$FakeErrorsPostRequest(
          [void Function(FakeErrorsPostRequestBuilder)? updates]) =>
      (new FakeErrorsPostRequestBuilder()..update(updates))._build();

  _$FakeErrorsPostRequest._({this.email, this.password}) : super._();

  @override
  FakeErrorsPostRequest rebuild(
          void Function(FakeErrorsPostRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FakeErrorsPostRequestBuilder toBuilder() =>
      new FakeErrorsPostRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FakeErrorsPostRequest &&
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
    return (newBuiltValueToStringHelper(r'FakeErrorsPostRequest')
          ..add('email', email)
          ..add('password', password))
        .toString();
  }
}

class FakeErrorsPostRequestBuilder
    implements Builder<FakeErrorsPostRequest, FakeErrorsPostRequestBuilder> {
  _$FakeErrorsPostRequest? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  FakeErrorsPostRequestBuilder() {
    FakeErrorsPostRequest._defaults(this);
  }

  FakeErrorsPostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _password = $v.password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FakeErrorsPostRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$FakeErrorsPostRequest;
  }

  @override
  void update(void Function(FakeErrorsPostRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FakeErrorsPostRequest build() => _build();

  _$FakeErrorsPostRequest _build() {
    final _$result = _$v ??
        new _$FakeErrorsPostRequest._(
          email: email,
          password: password,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
