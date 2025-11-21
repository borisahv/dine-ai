// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_page_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LoginPageFormFields {
  DmsFormFieldState<String> get email => throw _privateConstructorUsedError;
  DmsFormFieldState<String> get password => throw _privateConstructorUsedError;

  /// Create a copy of LoginPageFormFields
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginPageFormFieldsCopyWith<LoginPageFormFields> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginPageFormFieldsCopyWith<$Res> {
  factory $LoginPageFormFieldsCopyWith(
          LoginPageFormFields value, $Res Function(LoginPageFormFields) then) =
      _$LoginPageFormFieldsCopyWithImpl<$Res, LoginPageFormFields>;
  @useResult
  $Res call(
      {DmsFormFieldState<String> email, DmsFormFieldState<String> password});

  $DmsFormFieldStateCopyWith<String, $Res> get email;
  $DmsFormFieldStateCopyWith<String, $Res> get password;
}

/// @nodoc
class _$LoginPageFormFieldsCopyWithImpl<$Res, $Val extends LoginPageFormFields>
    implements $LoginPageFormFieldsCopyWith<$Res> {
  _$LoginPageFormFieldsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginPageFormFields
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as DmsFormFieldState<String>,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as DmsFormFieldState<String>,
    ) as $Val);
  }

  /// Create a copy of LoginPageFormFields
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DmsFormFieldStateCopyWith<String, $Res> get email {
    return $DmsFormFieldStateCopyWith<String, $Res>(_value.email, (value) {
      return _then(_value.copyWith(email: value) as $Val);
    });
  }

  /// Create a copy of LoginPageFormFields
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DmsFormFieldStateCopyWith<String, $Res> get password {
    return $DmsFormFieldStateCopyWith<String, $Res>(_value.password, (value) {
      return _then(_value.copyWith(password: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoginPageFormFieldsImplCopyWith<$Res>
    implements $LoginPageFormFieldsCopyWith<$Res> {
  factory _$$LoginPageFormFieldsImplCopyWith(_$LoginPageFormFieldsImpl value,
          $Res Function(_$LoginPageFormFieldsImpl) then) =
      __$$LoginPageFormFieldsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DmsFormFieldState<String> email, DmsFormFieldState<String> password});

  @override
  $DmsFormFieldStateCopyWith<String, $Res> get email;
  @override
  $DmsFormFieldStateCopyWith<String, $Res> get password;
}

/// @nodoc
class __$$LoginPageFormFieldsImplCopyWithImpl<$Res>
    extends _$LoginPageFormFieldsCopyWithImpl<$Res, _$LoginPageFormFieldsImpl>
    implements _$$LoginPageFormFieldsImplCopyWith<$Res> {
  __$$LoginPageFormFieldsImplCopyWithImpl(_$LoginPageFormFieldsImpl _value,
      $Res Function(_$LoginPageFormFieldsImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginPageFormFields
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_$LoginPageFormFieldsImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as DmsFormFieldState<String>,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as DmsFormFieldState<String>,
    ));
  }
}

/// @nodoc

class _$LoginPageFormFieldsImpl implements _LoginPageFormFields {
  const _$LoginPageFormFieldsImpl(
      {required this.email, required this.password});

  @override
  final DmsFormFieldState<String> email;
  @override
  final DmsFormFieldState<String> password;

  @override
  String toString() {
    return 'LoginPageFormFields(email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginPageFormFieldsImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, password);

  /// Create a copy of LoginPageFormFields
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginPageFormFieldsImplCopyWith<_$LoginPageFormFieldsImpl> get copyWith =>
      __$$LoginPageFormFieldsImplCopyWithImpl<_$LoginPageFormFieldsImpl>(
          this, _$identity);
}

abstract class _LoginPageFormFields implements LoginPageFormFields {
  const factory _LoginPageFormFields(
          {required final DmsFormFieldState<String> email,
          required final DmsFormFieldState<String> password}) =
      _$LoginPageFormFieldsImpl;

  @override
  DmsFormFieldState<String> get email;
  @override
  DmsFormFieldState<String> get password;

  /// Create a copy of LoginPageFormFields
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginPageFormFieldsImplCopyWith<_$LoginPageFormFieldsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LoginPageState {
  bool get progress => throw _privateConstructorUsedError;
  LoginPageFormFields get fields => throw _privateConstructorUsedError;

  /// Create a copy of LoginPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginPageStateCopyWith<LoginPageState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginPageStateCopyWith<$Res> {
  factory $LoginPageStateCopyWith(
          LoginPageState value, $Res Function(LoginPageState) then) =
      _$LoginPageStateCopyWithImpl<$Res, LoginPageState>;
  @useResult
  $Res call({bool progress, LoginPageFormFields fields});

  $LoginPageFormFieldsCopyWith<$Res> get fields;
}

/// @nodoc
class _$LoginPageStateCopyWithImpl<$Res, $Val extends LoginPageState>
    implements $LoginPageStateCopyWith<$Res> {
  _$LoginPageStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? progress = null,
    Object? fields = null,
  }) {
    return _then(_value.copyWith(
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as bool,
      fields: null == fields
          ? _value.fields
          : fields // ignore: cast_nullable_to_non_nullable
              as LoginPageFormFields,
    ) as $Val);
  }

  /// Create a copy of LoginPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LoginPageFormFieldsCopyWith<$Res> get fields {
    return $LoginPageFormFieldsCopyWith<$Res>(_value.fields, (value) {
      return _then(_value.copyWith(fields: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoginPageStateImplCopyWith<$Res>
    implements $LoginPageStateCopyWith<$Res> {
  factory _$$LoginPageStateImplCopyWith(_$LoginPageStateImpl value,
          $Res Function(_$LoginPageStateImpl) then) =
      __$$LoginPageStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool progress, LoginPageFormFields fields});

  @override
  $LoginPageFormFieldsCopyWith<$Res> get fields;
}

/// @nodoc
class __$$LoginPageStateImplCopyWithImpl<$Res>
    extends _$LoginPageStateCopyWithImpl<$Res, _$LoginPageStateImpl>
    implements _$$LoginPageStateImplCopyWith<$Res> {
  __$$LoginPageStateImplCopyWithImpl(
      _$LoginPageStateImpl _value, $Res Function(_$LoginPageStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? progress = null,
    Object? fields = null,
  }) {
    return _then(_$LoginPageStateImpl(
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as bool,
      fields: null == fields
          ? _value.fields
          : fields // ignore: cast_nullable_to_non_nullable
              as LoginPageFormFields,
    ));
  }
}

/// @nodoc

class _$LoginPageStateImpl implements _LoginPageState {
  const _$LoginPageStateImpl({required this.progress, required this.fields});

  @override
  final bool progress;
  @override
  final LoginPageFormFields fields;

  @override
  String toString() {
    return 'LoginPageState(progress: $progress, fields: $fields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginPageStateImpl &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.fields, fields) || other.fields == fields));
  }

  @override
  int get hashCode => Object.hash(runtimeType, progress, fields);

  /// Create a copy of LoginPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginPageStateImplCopyWith<_$LoginPageStateImpl> get copyWith =>
      __$$LoginPageStateImplCopyWithImpl<_$LoginPageStateImpl>(
          this, _$identity);
}

abstract class _LoginPageState implements LoginPageState {
  const factory _LoginPageState(
      {required final bool progress,
      required final LoginPageFormFields fields}) = _$LoginPageStateImpl;

  @override
  bool get progress;
  @override
  LoginPageFormFields get fields;

  /// Create a copy of LoginPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginPageStateImplCopyWith<_$LoginPageStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
