// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:app/presentation/pages/auth/login_page/login_page.dart' as _i3;
import 'package:app/presentation/pages/form/fill_form_page/fill_form_page.dart'
    as _i1;
import 'package:app/presentation/pages/form/form_list_page/form_list_page.dart'
    as _i2;
import 'package:app/presentation/pages/project_list_page/project_list_page.dart'
    as _i4;
import 'package:app/presentation/pages/response/response_details_page/response_details_page.dart'
    as _i5;
import 'package:app/presentation/pages/response/response_form_page/response_form_page.dart'
    as _i6;
import 'package:app/presentation/pages/response/response_list_page/response_list_page.dart'
    as _i7;
import 'package:auto_route/auto_route.dart' as _i8;
import 'package:flutter/material.dart' as _i9;

/// generated route for
/// [_i1.FillFormPage]
class FillFormRoute extends _i8.PageRouteInfo<FillFormRouteArgs> {
  FillFormRoute({
    _i9.Key? key,
    required String name,
    List<_i8.PageRouteInfo>? children,
  }) : super(
          FillFormRoute.name,
          args: FillFormRouteArgs(
            key: key,
            name: name,
          ),
          initialChildren: children,
        );

  static const String name = 'FillFormRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FillFormRouteArgs>();
      return _i1.FillFormPage(
        key: args.key,
        name: args.name,
      );
    },
  );
}

class FillFormRouteArgs {
  const FillFormRouteArgs({
    this.key,
    required this.name,
  });

  final _i9.Key? key;

  final String name;

  @override
  String toString() {
    return 'FillFormRouteArgs{key: $key, name: $name}';
  }
}

/// generated route for
/// [_i2.FormListPage]
class FormListRoute extends _i8.PageRouteInfo<FormListRouteArgs> {
  FormListRoute({
    _i9.Key? key,
    required String organizationId,
    required ({String id, String name}) project,
    List<_i8.PageRouteInfo>? children,
  }) : super(
          FormListRoute.name,
          args: FormListRouteArgs(
            key: key,
            organizationId: organizationId,
            project: project,
          ),
          initialChildren: children,
        );

  static const String name = 'FormListRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FormListRouteArgs>();
      return _i8.WrappedRoute(
          child: _i2.FormListPage(
        key: args.key,
        organizationId: args.organizationId,
        project: args.project,
      ));
    },
  );
}

class FormListRouteArgs {
  const FormListRouteArgs({
    this.key,
    required this.organizationId,
    required this.project,
  });

  final _i9.Key? key;

  final String organizationId;

  final ({String id, String name}) project;

  @override
  String toString() {
    return 'FormListRouteArgs{key: $key, organizationId: $organizationId, project: $project}';
  }
}

/// generated route for
/// [_i3.LoginPage]
class LoginRoute extends _i8.PageRouteInfo<void> {
  const LoginRoute({List<_i8.PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return _i8.WrappedRoute(child: const _i3.LoginPage());
    },
  );
}

/// generated route for
/// [_i4.ProjectListPage]
class ProjectListRoute extends _i8.PageRouteInfo<void> {
  const ProjectListRoute({List<_i8.PageRouteInfo>? children})
      : super(
          ProjectListRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProjectListRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return _i8.WrappedRoute(child: const _i4.ProjectListPage());
    },
  );
}

/// generated route for
/// [_i5.ResponseDetailsPage]
class ResponseDetailsRoute extends _i8.PageRouteInfo<ResponseDetailsRouteArgs> {
  ResponseDetailsRoute({
    _i9.Key? key,
    required String organizationId,
    required String projectId,
    required ({String id, String name}) form,
    required String responseId,
    List<_i8.PageRouteInfo>? children,
  }) : super(
          ResponseDetailsRoute.name,
          args: ResponseDetailsRouteArgs(
            key: key,
            organizationId: organizationId,
            projectId: projectId,
            form: form,
            responseId: responseId,
          ),
          initialChildren: children,
        );

  static const String name = 'ResponseDetailsRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResponseDetailsRouteArgs>();
      return _i8.WrappedRoute(
          child: _i5.ResponseDetailsPage(
        key: args.key,
        organizationId: args.organizationId,
        projectId: args.projectId,
        form: args.form,
        responseId: args.responseId,
      ));
    },
  );
}

class ResponseDetailsRouteArgs {
  const ResponseDetailsRouteArgs({
    this.key,
    required this.organizationId,
    required this.projectId,
    required this.form,
    required this.responseId,
  });

  final _i9.Key? key;

  final String organizationId;

  final String projectId;

  final ({String id, String name}) form;

  final String responseId;

  @override
  String toString() {
    return 'ResponseDetailsRouteArgs{key: $key, organizationId: $organizationId, projectId: $projectId, form: $form, responseId: $responseId}';
  }
}

/// generated route for
/// [_i6.ResponseFormPage]
class ResponseFormRoute extends _i8.PageRouteInfo<ResponseFormRouteArgs> {
  ResponseFormRoute({
    _i9.Key? key,
    required String organizationId,
    required String projectId,
    required ({String id, String name}) form,
    List<_i8.PageRouteInfo>? children,
  }) : super(
          ResponseFormRoute.name,
          args: ResponseFormRouteArgs(
            key: key,
            organizationId: organizationId,
            projectId: projectId,
            form: form,
          ),
          initialChildren: children,
        );

  static const String name = 'ResponseFormRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResponseFormRouteArgs>();
      return _i8.WrappedRoute(
          child: _i6.ResponseFormPage(
        key: args.key,
        organizationId: args.organizationId,
        projectId: args.projectId,
        form: args.form,
      ));
    },
  );
}

class ResponseFormRouteArgs {
  const ResponseFormRouteArgs({
    this.key,
    required this.organizationId,
    required this.projectId,
    required this.form,
  });

  final _i9.Key? key;

  final String organizationId;

  final String projectId;

  final ({String id, String name}) form;

  @override
  String toString() {
    return 'ResponseFormRouteArgs{key: $key, organizationId: $organizationId, projectId: $projectId, form: $form}';
  }
}

/// generated route for
/// [_i7.ResponseListPage]
class ResponseListRoute extends _i8.PageRouteInfo<ResponseListRouteArgs> {
  ResponseListRoute({
    _i9.Key? key,
    required String organizationId,
    required String projectId,
    required ({String id, String name}) form,
    List<_i8.PageRouteInfo>? children,
  }) : super(
          ResponseListRoute.name,
          args: ResponseListRouteArgs(
            key: key,
            organizationId: organizationId,
            projectId: projectId,
            form: form,
          ),
          initialChildren: children,
        );

  static const String name = 'ResponseListRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResponseListRouteArgs>();
      return _i8.WrappedRoute(
          child: _i7.ResponseListPage(
        key: args.key,
        organizationId: args.organizationId,
        projectId: args.projectId,
        form: args.form,
      ));
    },
  );
}

class ResponseListRouteArgs {
  const ResponseListRouteArgs({
    this.key,
    required this.organizationId,
    required this.projectId,
    required this.form,
  });

  final _i9.Key? key;

  final String organizationId;

  final String projectId;

  final ({String id, String name}) form;

  @override
  String toString() {
    return 'ResponseListRouteArgs{key: $key, organizationId: $organizationId, projectId: $projectId, form: $form}';
  }
}
