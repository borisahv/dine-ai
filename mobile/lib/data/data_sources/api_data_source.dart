import 'package:api_client/api_client.dart';
import 'package:app/data/data_sources/hive_data_source.dart';
import 'package:injectable/injectable.dart';

abstract class ApiDataSource {
  ApiClient get api;
  DefaultApi get repository;

  Future<void> setToken(String? token);
}

@Singleton(as: ApiDataSource)
class ApiDataSourceImpl implements ApiDataSource {
  final ApiClient _api;
  final DefaultApi _repository;
  final HiveDataSource _hiveDataSource;

  ApiDataSourceImpl({
    required ApiClient api,
    required HiveDataSource hiveDataSource,
  })  : _hiveDataSource = hiveDataSource,
        _api = api,
        _repository = api.getDefaultApi();

  @PostConstruct(preResolve: true)
  Future<void> init() async {
    final token = await _hiveDataSource.getToken();
    await setToken(token);
  }

  @override
  ApiClient get api => _api;

  @override
  DefaultApi get repository => _repository;

  @override
  Future<void> setToken(String? token) async {
    if (token != null) {
      _api.setBearerAuth('Bearer', token);
    }
  }
}
