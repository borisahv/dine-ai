import 'package:app/common/types/form_field_error.dart';
import 'package:app/presentation/const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBar(
  BuildContext context,
  String text,
) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();

  return ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      shape: RoundedRectangleBorder(
        borderRadius: inputRadius,
      ),
      content: Text(
        text,
      ),
    ),
  );
}

void showFirstFormErrors({
  required BuildContext context,
  required Object error,
}) {
  final message = error is List<FormFieldError>
      ? error.first.message
      : 'Une erreur s\'est produite';
  showSnackBar(context, message);
}

void showFormErrors({
  required BuildContext context,
  required GlobalKey<FormBuilderState> formKey,
  required Object error,
}) {
  if (error is! List<FormFieldError>) {
    showSnackBar(context, 'Une erreur s\'est produite');
  } else {
    var formHasField = false;

    for (final field in error) {
      if (field.path == null ||
          formKey.currentState?.fields.containsKey(field.path) != true) {
        continue;
      }
      formHasField = true;
      formKey.currentState?.fields[field.path]?.invalidate(field.message);
    }

    if (!formHasField) {
      showFirstFormErrors(context: context, error: error);
    }
  }
}

extension AsyncSnapshotExtension<T> on AsyncSnapshot<T> {
  R when<R>({
    required R loading,
    required R Function(Object error, StackTrace? stackTrace) error,
    required R Function(T? data) data,
  }) {
    if (connectionState == ConnectionState.waiting) {
      return loading;
    }

    if (hasError) {
      return error(error, stackTrace);
    }

    return data(this.data);
  }
}

String formatDateTime(DateTime value) {
  final format = DateFormat.yMMMd('fr_FR').add_Hm();
  return format.format(value);
}
