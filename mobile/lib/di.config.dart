// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:api_client/api_client.dart' as _i633;
import 'package:app/data/data_sources/api_data_source.dart' as _i269;
import 'package:app/data/data_sources/hive_data_source.dart' as _i555;
import 'package:app/data/repositories/auth_repository_impl.dart' as _i245;
import 'package:app/data/repositories/form_repository_impl.dart' as _i36;
import 'package:app/data/repositories/home_page_repository_impl.dart' as _i446;
import 'package:app/data/use_cases/auth/is_authenticated_impl.dart' as _i990;
import 'package:app/data/use_cases/get_response_details_impl.dart' as _i536;
import 'package:app/data/use_cases/get_responses_impl.dart' as _i682;
import 'package:app/data/use_cases/save_response_impl.dart' as _i380;
import 'package:app/di.dart' as _i699;
import 'package:app/domain/repositories/auth_repository.dart' as _i868;
import 'package:app/domain/repositories/form_repository.dart' as _i154;
import 'package:app/domain/repositories/home_page_repository.dart' as _i444;
import 'package:app/domain/use_cases/auth/is_authenticated.dart' as _i272;
import 'package:app/domain/use_cases/auth/login.dart' as _i284;
import 'package:app/domain/use_cases/get_response_details.dart' as _i298;
import 'package:app/domain/use_cases/get_responses.dart' as _i467;
import 'package:app/domain/use_cases/save_response.dart' as _i584;
import 'package:app/presentation/pages/auth/login_page/login_page_bloc.dart'
    as _i514;
import 'package:app/presentation/pages/auth/login_page/login_page_state.dart'
    as _i354;
import 'package:app/presentation/pages/form/form_list_page/form_list_page_bloc.dart'
    as _i1044;
import 'package:app/presentation/pages/form/form_list_page/form_list_page_state.dart'
    as _i120;
import 'package:app/presentation/pages/project_list_page/project_list_page_bloc.dart'
    as _i287;
import 'package:app/presentation/pages/project_list_page/project_list_page_state.dart'
    as _i935;
import 'package:app/presentation/pages/response/response_details_page/response_details_page_bloc.dart'
    as _i214;
import 'package:app/presentation/pages/response/response_details_page/response_details_page_state.dart'
    as _i466;
import 'package:app/presentation/pages/response/response_form_page/response_form_page_bloc.dart'
    as _i657;
import 'package:app/presentation/pages/response/response_form_page/response_form_page_state.dart'
    as _i594;
import 'package:app/presentation/pages/response/response_list_page/response_list_page_bloc.dart'
    as _i650;
import 'package:app/presentation/pages/response/response_list_page/response_list_page_state.dart'
    as _i133;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.singleton<_i633.ApiClient>(() => registerModule.api);
    await gh.singletonAsync<_i555.HiveDataSource>(
      () {
        final i = _i555.HiveDataSourceImpl();
        return i.init().then((_) => i);
      },
      preResolve: true,
    );
    gh.singleton<_i272.IsAuthenticated>(() =>
        _i990.IsAuthenticatedImpl(hiveDataSource: gh<_i555.HiveDataSource>()));
    await gh.singletonAsync<_i269.ApiDataSource>(
      () {
        final i = _i269.ApiDataSourceImpl(
          api: gh<_i633.ApiClient>(),
          hiveDataSource: gh<_i555.HiveDataSource>(),
        );
        return i.init().then((_) => i);
      },
      preResolve: true,
    );
    gh.singleton<_i467.GetResponses>(
        () => _i682.GetResponsesImpl(api: gh<_i269.ApiDataSource>()));
    gh.singleton<_i584.SaveResponse>(
        () => _i380.SaveResponseImpl(api: gh<_i269.ApiDataSource>()));
    gh.singleton<_i444.HomePageRepository>(
        () => _i446.HomePageRepositoryImpl(api: gh<_i269.ApiDataSource>()));
    gh.singleton<_i154.FormRepository>(
        () => _i36.FormRepositoryImpl(api: gh<_i269.ApiDataSource>()));
    gh.singleton<_i868.AuthRepository>(
        () => _i245.AuthRepositoryImpl(apiClient: gh<_i269.ApiDataSource>()));
    gh.singleton<_i298.GetResponseDetails>(
        () => _i536.GetResponseDetailsImpl(api: gh<_i269.ApiDataSource>()));
    gh.factoryParam<_i1044.FormListPageBloc, _i120.FormListPageState, dynamic>((
      initialState,
      _,
    ) =>
        _i1044.FormListPageBloc(
          initialState: initialState,
          formRepository: gh<_i154.FormRepository>(),
        ));
    gh.factoryParam<_i287.ProjectListPageBloc, _i935.ProjectListPageState,
        dynamic>((
      initialState,
      _,
    ) =>
        _i287.ProjectListPageBloc(
          initialState: initialState,
          homePageRepository: gh<_i444.HomePageRepository>(),
        ));
    gh.factoryParam<_i650.ResponseListPageBloc, _i133.ResponseListPageState,
        dynamic>((
      initialState,
      _,
    ) =>
        _i650.ResponseListPageBloc(
          initialState: initialState,
          getResponses: gh<_i467.GetResponses>(),
        ));
    gh.factoryParam<_i657.ResponseFormPageBloc, _i594.ResponseFormPageState,
        dynamic>((
      initialState,
      _,
    ) =>
        _i657.ResponseFormPageBloc(
          initialState: initialState,
          formRepository: gh<_i154.FormRepository>(),
          saveResponse: gh<_i584.SaveResponse>(),
        ));
    gh.singleton<_i284.Login>(() => _i284.Login(
          authRepository: gh<_i868.AuthRepository>(),
          apiClientDataSource: gh<_i269.ApiDataSource>(),
          hiveDataSource: gh<_i555.HiveDataSource>(),
        ));
    gh.factoryParam<_i214.ResponseDetailsPageBloc,
        _i466.ResponseDetailsPageState, dynamic>((
      initialState,
      _,
    ) =>
        _i214.ResponseDetailsPageBloc(
          initialState: initialState,
          getResponseDetails: gh<_i298.GetResponseDetails>(),
        ));
    gh.factoryParam<_i514.LoginPageBloc, _i354.LoginPageState, dynamic>((
      initialState,
      _,
    ) =>
        _i514.LoginPageBloc(
          initialState: initialState,
          login: gh<_i284.Login>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i699.RegisterModule {}
