// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'response_form_page_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ResponseFormPageState {
  AsyncSnapshot<FormDetails> get form => throw _privateConstructorUsedError;
  bool get submitting => throw _privateConstructorUsedError;

  /// Create a copy of ResponseFormPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ResponseFormPageStateCopyWith<ResponseFormPageState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResponseFormPageStateCopyWith<$Res> {
  factory $ResponseFormPageStateCopyWith(ResponseFormPageState value,
          $Res Function(ResponseFormPageState) then) =
      _$ResponseFormPageStateCopyWithImpl<$Res, ResponseFormPageState>;
  @useResult
  $Res call({AsyncSnapshot<FormDetails> form, bool submitting});
}

/// @nodoc
class _$ResponseFormPageStateCopyWithImpl<$Res,
        $Val extends ResponseFormPageState>
    implements $ResponseFormPageStateCopyWith<$Res> {
  _$ResponseFormPageStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ResponseFormPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? form = null,
    Object? submitting = null,
  }) {
    return _then(_value.copyWith(
      form: null == form
          ? _value.form
          : form // ignore: cast_nullable_to_non_nullable
              as AsyncSnapshot<FormDetails>,
      submitting: null == submitting
          ? _value.submitting
          : submitting // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ResponseFormPageStateImplCopyWith<$Res>
    implements $ResponseFormPageStateCopyWith<$Res> {
  factory _$$ResponseFormPageStateImplCopyWith(
          _$ResponseFormPageStateImpl value,
          $Res Function(_$ResponseFormPageStateImpl) then) =
      __$$ResponseFormPageStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AsyncSnapshot<FormDetails> form, bool submitting});
}

/// @nodoc
class __$$ResponseFormPageStateImplCopyWithImpl<$Res>
    extends _$ResponseFormPageStateCopyWithImpl<$Res,
        _$ResponseFormPageStateImpl>
    implements _$$ResponseFormPageStateImplCopyWith<$Res> {
  __$$ResponseFormPageStateImplCopyWithImpl(_$ResponseFormPageStateImpl _value,
      $Res Function(_$ResponseFormPageStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ResponseFormPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? form = null,
    Object? submitting = null,
  }) {
    return _then(_$ResponseFormPageStateImpl(
      form: null == form
          ? _value.form
          : form // ignore: cast_nullable_to_non_nullable
              as AsyncSnapshot<FormDetails>,
      submitting: null == submitting
          ? _value.submitting
          : submitting // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ResponseFormPageStateImpl implements _ResponseFormPageState {
  const _$ResponseFormPageStateImpl(
      {required this.form, required this.submitting});

  @override
  final AsyncSnapshot<FormDetails> form;
  @override
  final bool submitting;

  @override
  String toString() {
    return 'ResponseFormPageState(form: $form, submitting: $submitting)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResponseFormPageStateImpl &&
            (identical(other.form, form) || other.form == form) &&
            (identical(other.submitting, submitting) ||
                other.submitting == submitting));
  }

  @override
  int get hashCode => Object.hash(runtimeType, form, submitting);

  /// Create a copy of ResponseFormPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResponseFormPageStateImplCopyWith<_$ResponseFormPageStateImpl>
      get copyWith => __$$ResponseFormPageStateImplCopyWithImpl<
          _$ResponseFormPageStateImpl>(this, _$identity);
}

abstract class _ResponseFormPageState implements ResponseFormPageState {
  const factory _ResponseFormPageState(
      {required final AsyncSnapshot<FormDetails> form,
      required final bool submitting}) = _$ResponseFormPageStateImpl;

  @override
  AsyncSnapshot<FormDetails> get form;
  @override
  bool get submitting;

  /// Create a copy of ResponseFormPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResponseFormPageStateImplCopyWith<_$ResponseFormPageStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
