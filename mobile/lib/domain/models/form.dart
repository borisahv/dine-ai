enum FormFieldType {
  number('number'),
  text('text');

  final String value;
  const FormFieldType(this.value);

  factory FormFieldType.fromValue(String value) {
    return FormFieldType.values.firstWhere((type) => type.value == value);
  }
}
