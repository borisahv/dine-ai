import 'dart:async';

import 'package:app/di.dart';
import 'package:app/domain/repositories/home_page_repository.dart';
import 'package:app/presentation/helpers.dart';
import 'package:app/presentation/pages/project_list_page/project_list_page_bloc.dart';
import 'package:app/presentation/pages/project_list_page/project_list_page_state.dart';
import 'package:app/presentation/router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ProjectListPage extends StatefulWidget implements AutoRouteWrapper {
  const ProjectListPage({super.key});

  @override
  State<ProjectListPage> createState() => _ProjectListPageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return getIt<ProjectListPageBloc>(
          param1: ProjectListPageState(
            initialData: AsyncSnapshot.withData(
              ConnectionState.done,
              HomePageRepositoryInitialDataResult(organizations: []),
            ),
          ),
        );
      },
      child: this,
    );
  }
}

class _ProjectListPageState extends State<ProjectListPage> {
  @override
  void initState() {
    super.initState();
    unawaited(context.read<ProjectListPageBloc>().loadInitialData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Projets'),
      ),
      body: BlocBuilder<ProjectListPageBloc, ProjectListPageState>(
        builder: (context, state) {
          return state.initialData.when(
            loading: Center(
              child: CircularProgressIndicator(),
            ),
            error: (error, trace) {
              return Center(
                child: Column(
                  spacing: 32,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(error.toString()),
                    FilledButton(
                      onPressed: () {
                        unawaited(
                          context.read<ProjectListPageBloc>().loadInitialData(),
                        );
                      },
                      child: Text('Actualiser'),
                    ),
                  ],
                ),
              );
            },
            data: (initialData) {
              if (initialData == null) {
                throw UnimplementedError();
              }

              return ListView.builder(
                padding: EdgeInsetsDirectional.only(top: 16),
                itemCount: initialData.organizations.length,
                itemBuilder: (context, index) {
                  final organization = initialData.organizations[index];

                  final projectsView = ListView.builder(
                    shrinkWrap: true,
                    itemCount: organization.projects.length,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final project = organization.projects[index];

                      return ListTile(
                        title: Text(project.name),
                        onTap: () async {
                          AutoRouter.of(context).push(
                            FormListRoute(
                              organizationId: organization.id,
                              project: (id: project.id, name: project.name),
                            ),
                          );
                        },
                      );
                    },
                  );

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 16,
                        ),
                        child: Text(
                          organization.name,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      projectsView,
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
