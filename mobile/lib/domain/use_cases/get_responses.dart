import 'package:app/common/types/first_name_last_name.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_responses.freezed.dart';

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
class Response with _$Response {
  const factory Response({
    required String id,
    required DateTime updatedAt,
    required User submittedBy,
  }) = _Response;
}

abstract class GetResponses {
  Future<List<Response>> call({
    required String organizationId,
    required String projectId,
    required String formId,
  });
}
