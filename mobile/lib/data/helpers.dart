import 'dart:async';

import 'package:app/common/types/form_field_error.dart';
import 'package:dio/dio.dart';

FutureOr<T> throwFormFieldErrors<T>(FutureOr<T> Function() callback) async {
  try {
    return await callback();
  } on DioException catch (error) {
    if (error.response?.statusCode != 400 &&
        error.response?.statusCode != 401) {
      rethrow;
    }

    throw (error.response?.data as List)
        .map((json) => FormFieldError.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
