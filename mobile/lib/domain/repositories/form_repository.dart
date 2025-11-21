import 'package:freezed_annotation/freezed_annotation.dart';

part 'form_repository.freezed.dart';

@freezed
class Form with _$Form {
  const factory Form({
    required String name,
    required String id,
  }) = _Form;
}

@freezed
class Field with _$Field {
  const factory Field({
    required String id,
    required String name,
    required bool mandatory,
    required String type,
  }) = _Field;
}

@freezed
class FormDetails with _$FormDetails {
  const factory FormDetails({
    required String id,
    required String name,
    required List<Field> fields,
  }) = _FormDetails;
}

abstract class FormRepository {
  Future<List<Form>> findAll(String organizationId, String projectId);
  Future<FormDetails> getOne(
    String organizationId,
    String projectId,
    String formId,
  );
}
