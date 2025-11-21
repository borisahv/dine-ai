import 'package:api_client/api_client.dart';
import 'package:app/data/data_sources/api_data_source.dart';
import 'package:app/data/helpers.dart';
import 'package:app/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final ApiDataSource _apiClient;

  AuthRepositoryImpl({required ApiDataSource apiClient})
      : _apiClient = apiClient;

  @override
  Future<String> login(String email, String password) async {
    final request = V1LoginPostRequest(
      (b) => b
        ..email = email
        ..password = password,
    );

    return throwFormFieldErrors(() {
      return _apiClient.repository
          .v1LoginPost(v1LoginPostRequest: request)
          .then((response) => response.data!.token!);
    });
  }
}
