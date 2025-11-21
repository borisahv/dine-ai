import 'package:injectable/injectable.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class HiveDataSource {
  String get configBoxName;
  String get configBoxToken;

  Box<dynamic> get configBox;

  Future<String?> getToken();
  Future<void> setToken(String? token);
}

@Singleton(as: HiveDataSource)
class HiveDataSourceImpl implements HiveDataSource {
  @override
  String get configBoxName => 'config';

  @override
  String get configBoxToken => 'token';

  @PostConstruct(preResolve: true)
  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(configBoxName);
  }

  @override
  Box<dynamic> get configBox => Hive.box(configBoxName);

  @override
  Future<String?> getToken() async {
    return configBox.get(configBoxToken) as String?;
  }

  @override
  Future<void> setToken(String? token) async {
    await configBox.put(configBoxToken, token);
  }
}
