import 'package:app/presentation/types/form_field_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class DmsPasswordField extends StatelessWidget {
  final DmsFormFieldState<String> field;
  final String labelText;

  const DmsPasswordField({
    super.key,
    required this.field,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      name: field.name,
      validator: field.validator,
      initialValue: field.value,
      obscureText: true,
      decoration: InputDecoration(labelText: labelText),
    );
  }
}
