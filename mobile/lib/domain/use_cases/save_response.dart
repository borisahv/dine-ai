import 'package:freezed_annotation/freezed_annotation.dart';

part 'save_response.freezed.dart';

@freezed
class Field with _$Field {
  const factory Field({
    required String id,
    required List<int>? intValues,
    required List<String>? textValues,
  }) = _Field;
}

abstract class SaveResponse {
  Future<void> call({
    required String organizationId,
    required String projectId,
    required String formId,
    required List<Field> fields,
  });
}
