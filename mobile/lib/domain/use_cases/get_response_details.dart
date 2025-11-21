import 'package:app/common/types/first_name_last_name.dart';
import 'package:app/domain/models/form.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_response_details.freezed.dart';

@freezed
class Field with _$Field {
  const factory Field({
    required String id,
    required String name,
    required FormFieldType type,
    required List<int>? intValues,
    required List<String>? textValues,
  }) = _Field;
}

@freezed
class User with _$User, FirstNameLastName {
  @With<FirstNameLastName>()
  const factory User({
    required String id,
    required String firstName,
    required String lastName,
  }) = _User;
}

@freezed
class ResponseDetails with _$ResponseDetails {
  const factory ResponseDetails({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    required User submittedBy,
    required List<Field> fields,
  }) = _ResponseDetails;
}

abstract class GetResponseDetails {
  Future<ResponseDetails> call({
    required String organizationId,
    required String projectId,
    required String formId,
    required String responseId,
  });
}
