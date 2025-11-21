import 'package:freezed_annotation/freezed_annotation.dart';

part 'async_data.freezed.dart';

@freezed
sealed class AsyncData<T> with _$AsyncData<T> {
  const AsyncData._();

  const factory AsyncData.loading() = AsyncDataLoading<T>;
  const factory AsyncData.error(Object error, StackTrace trace) =
      AsyncDataError<T>;
  const factory AsyncData.success(T data) = AsyncDataSuccess<T>;
}
