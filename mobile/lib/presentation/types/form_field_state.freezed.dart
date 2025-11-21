// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'form_field_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DmsFormFieldState<T> {
  String get name => throw _privateConstructorUsedError;
  T? get value => throw _privateConstructorUsedError;
  FormFieldValidator<T>? get validator => throw _privateConstructorUsedError;

  /// Create a copy of DmsFormFieldState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DmsFormFieldStateCopyWith<T, DmsFormFieldState<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DmsFormFieldStateCopyWith<T, $Res> {
  factory $DmsFormFieldStateCopyWith(DmsFormFieldState<T> value,
          $Res Function(DmsFormFieldState<T>) then) =
      _$DmsFormFieldStateCopyWithImpl<T, $Res, DmsFormFieldState<T>>;
  @useResult
  $Res call({String name, T? value, FormFieldValidator<T>? validator});
}

/// @nodoc
class _$DmsFormFieldStateCopyWithImpl<T, $Res,
        $Val extends DmsFormFieldState<T>>
    implements $DmsFormFieldStateCopyWith<T, $Res> {
  _$DmsFormFieldStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DmsFormFieldState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? value = freezed,
    Object? validator = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T?,
      validator: freezed == validator
          ? _value.validator
          : validator // ignore: cast_nullable_to_non_nullable
              as FormFieldValidator<T>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DmsFormFieldStateImplCopyWith<T, $Res>
    implements $DmsFormFieldStateCopyWith<T, $Res> {
  factory _$$DmsFormFieldStateImplCopyWith(_$DmsFormFieldStateImpl<T> value,
          $Res Function(_$DmsFormFieldStateImpl<T>) then) =
      __$$DmsFormFieldStateImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({String name, T? value, FormFieldValidator<T>? validator});
}

/// @nodoc
class __$$DmsFormFieldStateImplCopyWithImpl<T, $Res>
    extends _$DmsFormFieldStateCopyWithImpl<T, $Res, _$DmsFormFieldStateImpl<T>>
    implements _$$DmsFormFieldStateImplCopyWith<T, $Res> {
  __$$DmsFormFieldStateImplCopyWithImpl(_$DmsFormFieldStateImpl<T> _value,
      $Res Function(_$DmsFormFieldStateImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of DmsFormFieldState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? value = freezed,
    Object? validator = freezed,
  }) {
    return _then(_$DmsFormFieldStateImpl<T>(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T?,
      validator: freezed == validator
          ? _value.validator
          : validator // ignore: cast_nullable_to_non_nullable
              as FormFieldValidator<T>?,
    ));
  }
}

/// @nodoc

class _$DmsFormFieldStateImpl<T> implements _DmsFormFieldState<T> {
  const _$DmsFormFieldStateImpl(
      {required this.name, this.value, this.validator});

  @override
  final String name;
  @override
  final T? value;
  @override
  final FormFieldValidator<T>? validator;

  @override
  String toString() {
    return 'DmsFormFieldState<$T>(name: $name, value: $value, validator: $validator)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DmsFormFieldStateImpl<T> &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.value, value) &&
            (identical(other.validator, validator) ||
                other.validator == validator));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, name, const DeepCollectionEquality().hash(value), validator);

  /// Create a copy of DmsFormFieldState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DmsFormFieldStateImplCopyWith<T, _$DmsFormFieldStateImpl<T>>
      get copyWith =>
          __$$DmsFormFieldStateImplCopyWithImpl<T, _$DmsFormFieldStateImpl<T>>(
              this, _$identity);
}

abstract class _DmsFormFieldState<T> implements DmsFormFieldState<T> {
  const factory _DmsFormFieldState(
      {required final String name,
      final T? value,
      final FormFieldValidator<T>? validator}) = _$DmsFormFieldStateImpl<T>;

  @override
  String get name;
  @override
  T? get value;
  @override
  FormFieldValidator<T>? get validator;

  /// Create a copy of DmsFormFieldState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DmsFormFieldStateImplCopyWith<T, _$DmsFormFieldStateImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}
