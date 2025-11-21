// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_list_page_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProjectListPageState {
  AsyncSnapshot<HomePageRepositoryInitialDataResult> get initialData =>
      throw _privateConstructorUsedError;

  /// Create a copy of ProjectListPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProjectListPageStateCopyWith<ProjectListPageState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectListPageStateCopyWith<$Res> {
  factory $ProjectListPageStateCopyWith(ProjectListPageState value,
          $Res Function(ProjectListPageState) then) =
      _$ProjectListPageStateCopyWithImpl<$Res, ProjectListPageState>;
  @useResult
  $Res call({AsyncSnapshot<HomePageRepositoryInitialDataResult> initialData});
}

/// @nodoc
class _$ProjectListPageStateCopyWithImpl<$Res,
        $Val extends ProjectListPageState>
    implements $ProjectListPageStateCopyWith<$Res> {
  _$ProjectListPageStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProjectListPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initialData = null,
  }) {
    return _then(_value.copyWith(
      initialData: null == initialData
          ? _value.initialData
          : initialData // ignore: cast_nullable_to_non_nullable
              as AsyncSnapshot<HomePageRepositoryInitialDataResult>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProjectListPageStateImplCopyWith<$Res>
    implements $ProjectListPageStateCopyWith<$Res> {
  factory _$$ProjectListPageStateImplCopyWith(_$ProjectListPageStateImpl value,
          $Res Function(_$ProjectListPageStateImpl) then) =
      __$$ProjectListPageStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AsyncSnapshot<HomePageRepositoryInitialDataResult> initialData});
}

/// @nodoc
class __$$ProjectListPageStateImplCopyWithImpl<$Res>
    extends _$ProjectListPageStateCopyWithImpl<$Res, _$ProjectListPageStateImpl>
    implements _$$ProjectListPageStateImplCopyWith<$Res> {
  __$$ProjectListPageStateImplCopyWithImpl(_$ProjectListPageStateImpl _value,
      $Res Function(_$ProjectListPageStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProjectListPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initialData = null,
  }) {
    return _then(_$ProjectListPageStateImpl(
      initialData: null == initialData
          ? _value.initialData
          : initialData // ignore: cast_nullable_to_non_nullable
              as AsyncSnapshot<HomePageRepositoryInitialDataResult>,
    ));
  }
}

/// @nodoc

class _$ProjectListPageStateImpl implements _ProjectListPageState {
  const _$ProjectListPageStateImpl({required this.initialData});

  @override
  final AsyncSnapshot<HomePageRepositoryInitialDataResult> initialData;

  @override
  String toString() {
    return 'ProjectListPageState(initialData: $initialData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectListPageStateImpl &&
            (identical(other.initialData, initialData) ||
                other.initialData == initialData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, initialData);

  /// Create a copy of ProjectListPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectListPageStateImplCopyWith<_$ProjectListPageStateImpl>
      get copyWith =>
          __$$ProjectListPageStateImplCopyWithImpl<_$ProjectListPageStateImpl>(
              this, _$identity);
}

abstract class _ProjectListPageState implements ProjectListPageState {
  const factory _ProjectListPageState(
      {required final AsyncSnapshot<HomePageRepositoryInitialDataResult>
          initialData}) = _$ProjectListPageStateImpl;

  @override
  AsyncSnapshot<HomePageRepositoryInitialDataResult> get initialData;

  /// Create a copy of ProjectListPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProjectListPageStateImplCopyWith<_$ProjectListPageStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
