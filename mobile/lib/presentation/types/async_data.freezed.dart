// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'async_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AsyncData<T> {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(Object error, StackTrace trace) error,
    required TResult Function(T data) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(Object error, StackTrace trace)? error,
    TResult? Function(T data)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(Object error, StackTrace trace)? error,
    TResult Function(T data)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AsyncDataLoading<T> value) loading,
    required TResult Function(AsyncDataError<T> value) error,
    required TResult Function(AsyncDataSuccess<T> value) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AsyncDataLoading<T> value)? loading,
    TResult? Function(AsyncDataError<T> value)? error,
    TResult? Function(AsyncDataSuccess<T> value)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AsyncDataLoading<T> value)? loading,
    TResult Function(AsyncDataError<T> value)? error,
    TResult Function(AsyncDataSuccess<T> value)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AsyncDataCopyWith<T, $Res> {
  factory $AsyncDataCopyWith(
          AsyncData<T> value, $Res Function(AsyncData<T>) then) =
      _$AsyncDataCopyWithImpl<T, $Res, AsyncData<T>>;
}

/// @nodoc
class _$AsyncDataCopyWithImpl<T, $Res, $Val extends AsyncData<T>>
    implements $AsyncDataCopyWith<T, $Res> {
  _$AsyncDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AsyncData
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AsyncDataLoadingImplCopyWith<T, $Res> {
  factory _$$AsyncDataLoadingImplCopyWith(_$AsyncDataLoadingImpl<T> value,
          $Res Function(_$AsyncDataLoadingImpl<T>) then) =
      __$$AsyncDataLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$AsyncDataLoadingImplCopyWithImpl<T, $Res>
    extends _$AsyncDataCopyWithImpl<T, $Res, _$AsyncDataLoadingImpl<T>>
    implements _$$AsyncDataLoadingImplCopyWith<T, $Res> {
  __$$AsyncDataLoadingImplCopyWithImpl(_$AsyncDataLoadingImpl<T> _value,
      $Res Function(_$AsyncDataLoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of AsyncData
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AsyncDataLoadingImpl<T> extends AsyncDataLoading<T> {
  const _$AsyncDataLoadingImpl() : super._();

  @override
  String toString() {
    return 'AsyncData<$T>.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AsyncDataLoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(Object error, StackTrace trace) error,
    required TResult Function(T data) success,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(Object error, StackTrace trace)? error,
    TResult? Function(T data)? success,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(Object error, StackTrace trace)? error,
    TResult Function(T data)? success,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AsyncDataLoading<T> value) loading,
    required TResult Function(AsyncDataError<T> value) error,
    required TResult Function(AsyncDataSuccess<T> value) success,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AsyncDataLoading<T> value)? loading,
    TResult? Function(AsyncDataError<T> value)? error,
    TResult? Function(AsyncDataSuccess<T> value)? success,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AsyncDataLoading<T> value)? loading,
    TResult Function(AsyncDataError<T> value)? error,
    TResult Function(AsyncDataSuccess<T> value)? success,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class AsyncDataLoading<T> extends AsyncData<T> {
  const factory AsyncDataLoading() = _$AsyncDataLoadingImpl<T>;
  const AsyncDataLoading._() : super._();
}

/// @nodoc
abstract class _$$AsyncDataErrorImplCopyWith<T, $Res> {
  factory _$$AsyncDataErrorImplCopyWith(_$AsyncDataErrorImpl<T> value,
          $Res Function(_$AsyncDataErrorImpl<T>) then) =
      __$$AsyncDataErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({Object error, StackTrace trace});
}

/// @nodoc
class __$$AsyncDataErrorImplCopyWithImpl<T, $Res>
    extends _$AsyncDataCopyWithImpl<T, $Res, _$AsyncDataErrorImpl<T>>
    implements _$$AsyncDataErrorImplCopyWith<T, $Res> {
  __$$AsyncDataErrorImplCopyWithImpl(_$AsyncDataErrorImpl<T> _value,
      $Res Function(_$AsyncDataErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of AsyncData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
    Object? trace = null,
  }) {
    return _then(_$AsyncDataErrorImpl<T>(
      null == error ? _value.error : error,
      null == trace
          ? _value.trace
          : trace // ignore: cast_nullable_to_non_nullable
              as StackTrace,
    ));
  }
}

/// @nodoc

class _$AsyncDataErrorImpl<T> extends AsyncDataError<T> {
  const _$AsyncDataErrorImpl(this.error, this.trace) : super._();

  @override
  final Object error;
  @override
  final StackTrace trace;

  @override
  String toString() {
    return 'AsyncData<$T>.error(error: $error, trace: $trace)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AsyncDataErrorImpl<T> &&
            const DeepCollectionEquality().equals(other.error, error) &&
            (identical(other.trace, trace) || other.trace == trace));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(error), trace);

  /// Create a copy of AsyncData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AsyncDataErrorImplCopyWith<T, _$AsyncDataErrorImpl<T>> get copyWith =>
      __$$AsyncDataErrorImplCopyWithImpl<T, _$AsyncDataErrorImpl<T>>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(Object error, StackTrace trace) error,
    required TResult Function(T data) success,
  }) {
    return error(this.error, trace);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(Object error, StackTrace trace)? error,
    TResult? Function(T data)? success,
  }) {
    return error?.call(this.error, trace);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(Object error, StackTrace trace)? error,
    TResult Function(T data)? success,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this.error, trace);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AsyncDataLoading<T> value) loading,
    required TResult Function(AsyncDataError<T> value) error,
    required TResult Function(AsyncDataSuccess<T> value) success,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AsyncDataLoading<T> value)? loading,
    TResult? Function(AsyncDataError<T> value)? error,
    TResult? Function(AsyncDataSuccess<T> value)? success,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AsyncDataLoading<T> value)? loading,
    TResult Function(AsyncDataError<T> value)? error,
    TResult Function(AsyncDataSuccess<T> value)? success,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class AsyncDataError<T> extends AsyncData<T> {
  const factory AsyncDataError(final Object error, final StackTrace trace) =
      _$AsyncDataErrorImpl<T>;
  const AsyncDataError._() : super._();

  Object get error;
  StackTrace get trace;

  /// Create a copy of AsyncData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AsyncDataErrorImplCopyWith<T, _$AsyncDataErrorImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AsyncDataSuccessImplCopyWith<T, $Res> {
  factory _$$AsyncDataSuccessImplCopyWith(_$AsyncDataSuccessImpl<T> value,
          $Res Function(_$AsyncDataSuccessImpl<T>) then) =
      __$$AsyncDataSuccessImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({T data});
}

/// @nodoc
class __$$AsyncDataSuccessImplCopyWithImpl<T, $Res>
    extends _$AsyncDataCopyWithImpl<T, $Res, _$AsyncDataSuccessImpl<T>>
    implements _$$AsyncDataSuccessImplCopyWith<T, $Res> {
  __$$AsyncDataSuccessImplCopyWithImpl(_$AsyncDataSuccessImpl<T> _value,
      $Res Function(_$AsyncDataSuccessImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of AsyncData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$AsyncDataSuccessImpl<T>(
      freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$AsyncDataSuccessImpl<T> extends AsyncDataSuccess<T> {
  const _$AsyncDataSuccessImpl(this.data) : super._();

  @override
  final T data;

  @override
  String toString() {
    return 'AsyncData<$T>.success(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AsyncDataSuccessImpl<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  /// Create a copy of AsyncData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AsyncDataSuccessImplCopyWith<T, _$AsyncDataSuccessImpl<T>> get copyWith =>
      __$$AsyncDataSuccessImplCopyWithImpl<T, _$AsyncDataSuccessImpl<T>>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(Object error, StackTrace trace) error,
    required TResult Function(T data) success,
  }) {
    return success(data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(Object error, StackTrace trace)? error,
    TResult? Function(T data)? success,
  }) {
    return success?.call(data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(Object error, StackTrace trace)? error,
    TResult Function(T data)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AsyncDataLoading<T> value) loading,
    required TResult Function(AsyncDataError<T> value) error,
    required TResult Function(AsyncDataSuccess<T> value) success,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AsyncDataLoading<T> value)? loading,
    TResult? Function(AsyncDataError<T> value)? error,
    TResult? Function(AsyncDataSuccess<T> value)? success,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AsyncDataLoading<T> value)? loading,
    TResult Function(AsyncDataError<T> value)? error,
    TResult Function(AsyncDataSuccess<T> value)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class AsyncDataSuccess<T> extends AsyncData<T> {
  const factory AsyncDataSuccess(final T data) = _$AsyncDataSuccessImpl<T>;
  const AsyncDataSuccess._() : super._();

  T get data;

  /// Create a copy of AsyncData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AsyncDataSuccessImplCopyWith<T, _$AsyncDataSuccessImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
