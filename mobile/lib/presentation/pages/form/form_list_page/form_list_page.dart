import 'dart:async';

import 'package:app/di.dart';
import 'package:app/presentation/helpers.dart';
import 'package:app/presentation/pages/form/form_list_page/form_list_page_bloc.dart';
import 'package:app/presentation/pages/form/form_list_page/form_list_page_state.dart';
import 'package:app/presentation/router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class FormListPage extends StatefulWidget implements AutoRouteWrapper {
  final String organizationId;
  final ({String id, String name}) project;

  const FormListPage({
    super.key,
    required this.organizationId,
    required this.project,
  });

  @override
  State<FormListPage> createState() => _FormListPageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return getIt<FormListPageBloc>(
          param1: FormListPageState(
            forms: AsyncSnapshot.withData(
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

class _FormListPageState extends State<FormListPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      context
          .read<FormListPageBloc>()
          .loadInitialData(widget.organizationId, widget.project.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('${widget.project.name} - Formulaires'),
      ),
      body: BlocBuilder<FormListPageBloc, FormListPageState>(
        builder: (context, state) {
          return state.forms.when(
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
                          context.read<FormListPageBloc>().loadInitialData(
                                widget.organizationId,
                                widget.project.id,
                              ),
                        );
                      },
                      child: Text('Actualiser'),
                    ),
                  ],
                ),
              );
            },
            data: (forms) {
              if (forms == null) {
                throw UnimplementedError();
              }

              if (forms.isEmpty) {
                return Center(
                  child: Column(
                    spacing: 32,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Aucun formulaire'),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsetsDirectional.only(top: 16),
                itemCount: forms.length,
                itemBuilder: (context, index) {
                  final form = forms[index];

                  return ListTile(
                    title: Text(form.name),
                    onTap: () async {
                      AutoRouter.of(context).push(
                        ResponseListRoute(
                          organizationId: widget.organizationId,
                          projectId: widget.project.id,
                          form: (id: form.id, name: form.name),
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
    );
  }
}
