import 'package:api_client/api_client.dart';
import 'package:app/const.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:app/di.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() => getIt.init();

@module
abstract class RegisterModule {
  @singleton
  ApiClient get api => ApiClient(basePathOverride: apiUrl);
}
