// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'form_field_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FormFieldError _$FormFieldErrorFromJson(Map<String, dynamic> json) {
  return _FormFieldError.fromJson(json);
}

/// @nodoc
mixin _$FormFieldError {
  String get message => throw _privateConstructorUsedError;
  String? get path => throw _privateConstructorUsedError;
  String? get code => throw _privateConstructorUsedError;

  /// Serializes this FormFieldError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FormFieldError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FormFieldErrorCopyWith<FormFieldError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FormFieldErrorCopyWith<$Res> {
  factory $FormFieldErrorCopyWith(
          FormFieldError value, $Res Function(FormFieldError) then) =
      _$FormFieldErrorCopyWithImpl<$Res, FormFieldError>;
  @useResult
  $Res call({String message, String? path, String? code});
}

/// @nodoc
class _$FormFieldErrorCopyWithImpl<$Res, $Val extends FormFieldError>
    implements $FormFieldErrorCopyWith<$Res> {
  _$FormFieldErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FormFieldError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? path = freezed,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      path: freezed == path
          ? _value.path
          : path // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FormFieldErrorImplCopyWith<$Res>
    implements $FormFieldErrorCopyWith<$Res> {
  factory _$$FormFieldErrorImplCopyWith(_$FormFieldErrorImpl value,
          $Res Function(_$FormFieldErrorImpl) then) =
      __$$FormFieldErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? path, String? code});
}

/// @nodoc
class __$$FormFieldErrorImplCopyWithImpl<$Res>
    extends _$FormFieldErrorCopyWithImpl<$Res, _$FormFieldErrorImpl>
    implements _$$FormFieldErrorImplCopyWith<$Res> {
  __$$FormFieldErrorImplCopyWithImpl(
      _$FormFieldErrorImpl _value, $Res Function(_$FormFieldErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of FormFieldError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? path = freezed,
    Object? code = freezed,
  }) {
    return _then(_$FormFieldErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      path: freezed == path
          ? _value.path
          : path // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FormFieldErrorImpl implements _FormFieldError {
  const _$FormFieldErrorImpl({required this.message, this.path, this.code});

  factory _$FormFieldErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$FormFieldErrorImplFromJson(json);

  @override
  final String message;
  @override
  final String? path;
  @override
  final String? code;

  @override
  String toString() {
    return 'FormFieldError(message: $message, path: $path, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FormFieldErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message, path, code);

  /// Create a copy of FormFieldError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FormFieldErrorImplCopyWith<_$FormFieldErrorImpl> get copyWith =>
      __$$FormFieldErrorImplCopyWithImpl<_$FormFieldErrorImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FormFieldErrorImplToJson(
      this,
    );
  }
}

abstract class _FormFieldError implements FormFieldError {
  const factory _FormFieldError(
      {required final String message,
      final String? path,
      final String? code}) = _$FormFieldErrorImpl;

  factory _FormFieldError.fromJson(Map<String, dynamic> json) =
      _$FormFieldErrorImpl.fromJson;

  @override
  String get message;
  @override
  String? get path;
  @override
  String? get code;

  /// Create a copy of FormFieldError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FormFieldErrorImplCopyWith<_$FormFieldErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
