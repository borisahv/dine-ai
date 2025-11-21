import 'package:app/di.dart';
import 'package:app/domain/use_cases/auth/is_authenticated.dart';
import 'package:app/presentation/router.gr.dart';
import 'package:auto_route/auto_route.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes {
    return [
      AutoRoute(
        page: LoginRoute.page,
      ),
      AutoRoute(page: ProjectListRoute.page, initial: true),
      AutoRoute(page: FormListRoute.page),
      AutoRoute(page: FillFormRoute.page),
      AutoRoute(page: ResponseFormRoute.page),
      AutoRoute(page: ResponseListRoute.page),
      AutoRoute(page: ResponseDetailsRoute.page),
    ];
  }

  @override
  late final List<AutoRouteGuard> guards = [
    AutoRouteGuard.simple((resolver, router) async {
      final isAuthenticated = await getIt<IsAuthenticated>()();

      if (!isAuthenticated && resolver.route.name != LoginRoute.name) {
        resolver.redirect(LoginRoute());
      } else {
        resolver.next(true);
      }
    }),
  ];
}
