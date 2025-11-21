import 'package:app/data/data_sources/hive_data_source.dart';
import 'package:app/domain/use_cases/auth/is_authenticated.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: IsAuthenticated)
class IsAuthenticatedImpl implements IsAuthenticated {
  final HiveDataSource _hiveDataSource;

  IsAuthenticatedImpl({
    required HiveDataSource hiveDataSource,
  }) : _hiveDataSource = hiveDataSource;

  @override
  Future<bool> call() async {
    final token = await _hiveDataSource.getToken();
    return token != null;
  }
}
