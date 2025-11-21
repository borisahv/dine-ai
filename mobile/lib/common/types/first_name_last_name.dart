mixin FirstNameLastName {
  String get firstName;
  String get lastName;

  String get fullName => '$firstName $lastName';
}
