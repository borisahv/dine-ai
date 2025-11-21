// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_profile_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1ProfileGet200Response extends V1ProfileGet200Response {
  @override
  final String? id;
  @override
  final String? email;
  @override
  final String? phoneNumber;
  @override
  final String? firstName;
  @override
  final String? lastName;

  factory _$V1ProfileGet200Response(
          [void Function(V1ProfileGet200ResponseBuilder)? updates]) =>
      (new V1ProfileGet200ResponseBuilder()..update(updates))._build();

  _$V1ProfileGet200Response._(
      {this.id, this.email, this.phoneNumber, this.firstName, this.lastName})
      : super._();

  @override
  V1ProfileGet200Response rebuild(
          void Function(V1ProfileGet200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1ProfileGet200ResponseBuilder toBuilder() =>
      new V1ProfileGet200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1ProfileGet200Response &&
        id == other.id &&
        email == other.email &&
        phoneNumber == other.phoneNumber &&
        firstName == other.firstName &&
        lastName == other.lastName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, phoneNumber.hashCode);
    _$hash = $jc(_$hash, firstName.hashCode);
    _$hash = $jc(_$hash, lastName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'V1ProfileGet200Response')
          ..add('id', id)
          ..add('email', email)
          ..add('phoneNumber', phoneNumber)
          ..add('firstName', firstName)
          ..add('lastName', lastName))
        .toString();
  }
}

class V1ProfileGet200ResponseBuilder
    implements
        Builder<V1ProfileGet200Response, V1ProfileGet200ResponseBuilder> {
  _$V1ProfileGet200Response? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _phoneNumber;
  String? get phoneNumber => _$this._phoneNumber;
  set phoneNumber(String? phoneNumber) => _$this._phoneNumber = phoneNumber;

  String? _firstName;
  String? get firstName => _$this._firstName;
  set firstName(String? firstName) => _$this._firstName = firstName;

  String? _lastName;
  String? get lastName => _$this._lastName;
  set lastName(String? lastName) => _$this._lastName = lastName;

  V1ProfileGet200ResponseBuilder() {
    V1ProfileGet200Response._defaults(this);
  }

  V1ProfileGet200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _email = $v.email;
      _phoneNumber = $v.phoneNumber;
      _firstName = $v.firstName;
      _lastName = $v.lastName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1ProfileGet200Response other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1ProfileGet200Response;
  }

  @override
  void update(void Function(V1ProfileGet200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  V1ProfileGet200Response build() => _build();

  _$V1ProfileGet200Response _build() {
    final _$result = _$v ??
        new _$V1ProfileGet200Response._(
          id: id,
          email: email,
          phoneNumber: phoneNumber,
          firstName: firstName,
          lastName: lastName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
