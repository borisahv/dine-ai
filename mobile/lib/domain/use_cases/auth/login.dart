import 'package:app/data/data_sources/api_data_source.dart';
import 'package:app/data/data_sources/hive_data_source.dart';
import 'package:app/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@singleton
class Login {
  final AuthRepository _authRepository;
  final ApiDataSource _apiClientDataSource;
  final HiveDataSource _hiveDataSource;

  Login({
    required AuthRepository authRepository,
    required ApiDataSource apiClientDataSource,
    required HiveDataSource hiveDataSource,
  })  : _hiveDataSource = hiveDataSource,
        _authRepository = authRepository,
        _apiClientDataSource = apiClientDataSource;

  Future<void> call(String email, String password) async {
    final token = await _authRepository.login(email, password);

    await _hiveDataSource.setToken(token);
    await _apiClientDataSource.setToken(token);
  }
}
