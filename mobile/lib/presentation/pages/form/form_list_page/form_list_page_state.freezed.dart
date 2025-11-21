// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'form_list_page_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$FormListPageState {
  AsyncSnapshot<List<Form>> get forms => throw _privateConstructorUsedError;

  /// Create a copy of FormListPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FormListPageStateCopyWith<FormListPageState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FormListPageStateCopyWith<$Res> {
  factory $FormListPageStateCopyWith(
          FormListPageState value, $Res Function(FormListPageState) then) =
      _$FormListPageStateCopyWithImpl<$Res, FormListPageState>;
  @useResult
  $Res call({AsyncSnapshot<List<Form>> forms});
}

/// @nodoc
class _$FormListPageStateCopyWithImpl<$Res, $Val extends FormListPageState>
    implements $FormListPageStateCopyWith<$Res> {
  _$FormListPageStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FormListPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forms = null,
  }) {
    return _then(_value.copyWith(
      forms: null == forms
          ? _value.forms
          : forms // ignore: cast_nullable_to_non_nullable
              as AsyncSnapshot<List<Form>>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FormListPageStateImplCopyWith<$Res>
    implements $FormListPageStateCopyWith<$Res> {
  factory _$$FormListPageStateImplCopyWith(_$FormListPageStateImpl value,
          $Res Function(_$FormListPageStateImpl) then) =
      __$$FormListPageStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AsyncSnapshot<List<Form>> forms});
}

/// @nodoc
class __$$FormListPageStateImplCopyWithImpl<$Res>
    extends _$FormListPageStateCopyWithImpl<$Res, _$FormListPageStateImpl>
    implements _$$FormListPageStateImplCopyWith<$Res> {
  __$$FormListPageStateImplCopyWithImpl(_$FormListPageStateImpl _value,
      $Res Function(_$FormListPageStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of FormListPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forms = null,
  }) {
    return _then(_$FormListPageStateImpl(
      forms: null == forms
          ? _value.forms
          : forms // ignore: cast_nullable_to_non_nullable
              as AsyncSnapshot<List<Form>>,
    ));
  }
}

/// @nodoc

class _$FormListPageStateImpl implements _FormListPageState {
  const _$FormListPageStateImpl({required this.forms});

  @override
  final AsyncSnapshot<List<Form>> forms;

  @override
  String toString() {
    return 'FormListPageState(forms: $forms)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FormListPageStateImpl &&
            (identical(other.forms, forms) || other.forms == forms));
  }

  @override
  int get hashCode => Object.hash(runtimeType, forms);

  /// Create a copy of FormListPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FormListPageStateImplCopyWith<_$FormListPageStateImpl> get copyWith =>
      __$$FormListPageStateImplCopyWithImpl<_$FormListPageStateImpl>(
          this, _$identity);
}

abstract class _FormListPageState implements FormListPageState {
  const factory _FormListPageState(
          {required final AsyncSnapshot<List<Form>> forms}) =
      _$FormListPageStateImpl;

  @override
  AsyncSnapshot<List<Form>> get forms;

  /// Create a copy of FormListPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FormListPageStateImplCopyWith<_$FormListPageStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
