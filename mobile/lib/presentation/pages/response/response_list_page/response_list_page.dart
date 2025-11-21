import 'dart:async';

import 'package:app/di.dart';
import 'package:app/presentation/helpers.dart';
import 'package:app/presentation/pages/response/response_list_page/response_list_page_bloc.dart';
import 'package:app/presentation/pages/response/response_list_page/response_list_page_state.dart';
import 'package:app/presentation/router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ResponseListPage extends StatefulWidget implements AutoRouteWrapper {
  final String organizationId;
  final String projectId;
  final ({String id, String name}) form;

  const ResponseListPage({
    super.key,
    required this.organizationId,
    required this.projectId,
    required this.form,
  });

  @override
  State<ResponseListPage> createState() => _ResponseListPageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return getIt<ResponseListPageBloc>(
          param1: ResponseListPageState(
            responses: AsyncSnapshot.withData(
              ConnectionState.done,
              [],
            ),
          ),
        );
      },
      child: this,
    );
  }
}

class _ResponseListPageState extends State<ResponseListPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      context.read<ResponseListPageBloc>().loadInitialData(
            organizationId: widget.organizationId,
            projectId: widget.projectId,
            formId: widget.form.id,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('${widget.form.name} - Réponses'),
      ),
      body: BlocBuilder<ResponseListPageBloc, ResponseListPageState>(
        builder: (context, state) {
          return state.responses.when(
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
                      onPressed: () {},
                      child: Text('Actualiser'),
                    ),
                  ],
                ),
              );
            },
            data: (responses) {
              if (responses == null) {
                throw UnimplementedError();
              }

              if (responses.isEmpty) {
                return Center(
                  child: Column(
                    spacing: 32,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Aucune réponse'),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsetsDirectional.only(top: 16),
                itemCount: responses.length,
                itemBuilder: (context, index) {
                  final response = responses[index];

                  return ListTile(
                    title: Text(formatDateTime(response.updatedAt)),
                    subtitle: Text(response.submittedBy.fullName),
                    onTap: () async {
                      AutoRouter.of(context).push(
                        ResponseDetailsRoute(
                          organizationId: widget.organizationId,
                          projectId: widget.projectId,
                          form: widget.form,
                          responseId: response.id,
                        ),
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () async {
              AutoRouter.of(context).push(
                ResponseFormRoute(
                  organizationId: widget.organizationId,
                  projectId: widget.projectId,
                  form: widget.form,
                ),
              );
            },
            child: Text('Ajouter une réponse'),
          ),
        ),
      ),
    );
  }
}
