// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'response_details_page_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ResponseDetailsPageState {
  AsyncData<ResponseDetails> get response => throw _privateConstructorUsedError;

  /// Create a copy of ResponseDetailsPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ResponseDetailsPageStateCopyWith<ResponseDetailsPageState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResponseDetailsPageStateCopyWith<$Res> {
  factory $ResponseDetailsPageStateCopyWith(ResponseDetailsPageState value,
          $Res Function(ResponseDetailsPageState) then) =
      _$ResponseDetailsPageStateCopyWithImpl<$Res, ResponseDetailsPageState>;
  @useResult
  $Res call({AsyncData<ResponseDetails> response});

  $AsyncDataCopyWith<ResponseDetails, $Res> get response;
}

/// @nodoc
class _$ResponseDetailsPageStateCopyWithImpl<$Res,
        $Val extends ResponseDetailsPageState>
    implements $ResponseDetailsPageStateCopyWith<$Res> {
  _$ResponseDetailsPageStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ResponseDetailsPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? response = null,
  }) {
    return _then(_value.copyWith(
      response: null == response
          ? _value.response
          : response // ignore: cast_nullable_to_non_nullable
              as AsyncData<ResponseDetails>,
    ) as $Val);
  }

  /// Create a copy of ResponseDetailsPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AsyncDataCopyWith<ResponseDetails, $Res> get response {
    return $AsyncDataCopyWith<ResponseDetails, $Res>(_value.response, (value) {
      return _then(_value.copyWith(response: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ResponseDetailsPageStateImplCopyWith<$Res>
    implements $ResponseDetailsPageStateCopyWith<$Res> {
  factory _$$ResponseDetailsPageStateImplCopyWith(
          _$ResponseDetailsPageStateImpl value,
          $Res Function(_$ResponseDetailsPageStateImpl) then) =
      __$$ResponseDetailsPageStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AsyncData<ResponseDetails> response});

  @override
  $AsyncDataCopyWith<ResponseDetails, $Res> get response;
}

/// @nodoc
class __$$ResponseDetailsPageStateImplCopyWithImpl<$Res>
    extends _$ResponseDetailsPageStateCopyWithImpl<$Res,
        _$ResponseDetailsPageStateImpl>
    implements _$$ResponseDetailsPageStateImplCopyWith<$Res> {
  __$$ResponseDetailsPageStateImplCopyWithImpl(
      _$ResponseDetailsPageStateImpl _value,
      $Res Function(_$ResponseDetailsPageStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ResponseDetailsPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? response = null,
  }) {
    return _then(_$ResponseDetailsPageStateImpl(
      response: null == response
          ? _value.response
          : response // ignore: cast_nullable_to_non_nullable
              as AsyncData<ResponseDetails>,
    ));
  }
}

/// @nodoc

class _$ResponseDetailsPageStateImpl implements _ResponseDetailsPageState {
  const _$ResponseDetailsPageStateImpl({required this.response});

  @override
  final AsyncData<ResponseDetails> response;

  @override
  String toString() {
    return 'ResponseDetailsPageState(response: $response)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResponseDetailsPageStateImpl &&
            (identical(other.response, response) ||
                other.response == response));
  }

  @override
  int get hashCode => Object.hash(runtimeType, response);

  /// Create a copy of ResponseDetailsPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResponseDetailsPageStateImplCopyWith<_$ResponseDetailsPageStateImpl>
      get copyWith => __$$ResponseDetailsPageStateImplCopyWithImpl<
          _$ResponseDetailsPageStateImpl>(this, _$identity);
}

abstract class _ResponseDetailsPageState implements ResponseDetailsPageState {
  const factory _ResponseDetailsPageState(
          {required final AsyncData<ResponseDetails> response}) =
      _$ResponseDetailsPageStateImpl;

  @override
  AsyncData<ResponseDetails> get response;

  /// Create a copy of ResponseDetailsPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResponseDetailsPageStateImplCopyWith<_$ResponseDetailsPageStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
