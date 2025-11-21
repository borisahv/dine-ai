import 'dart:async';

import 'package:app/di.dart';
import 'package:app/domain/models/form.dart';
import 'package:app/presentation/pages/response/response_details_page/response_details_page_bloc.dart';
import 'package:app/presentation/pages/response/response_details_page/response_details_page_state.dart';
import 'package:app/presentation/types/async_data.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ResponseDetailsPage extends StatefulWidget implements AutoRouteWrapper {
  final String organizationId;
  final String projectId;
  final ({String id, String name}) form;
  final String responseId;

  const ResponseDetailsPage({
    super.key,
    required this.organizationId,
    required this.projectId,
    required this.form,
    required this.responseId,
  });

  @override
  State<ResponseDetailsPage> createState() => _ResponseDetailsPageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return getIt<ResponseDetailsPageBloc>(
          param1: ResponseDetailsPageState(
            response: AsyncData.loading(),
          ),
        );
      },
      child: this,
    );
  }
}

class _ResponseDetailsPageState extends State<ResponseDetailsPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      context.read<ResponseDetailsPageBloc>().loadInitialData(
            organizationId: widget.organizationId,
            projectId: widget.projectId,
            formId: widget.form.id,
            responseId: widget.responseId,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.form.name),
      ),
      body: BlocBuilder<ResponseDetailsPageBloc, ResponseDetailsPageState>(
        builder: (context, state) {
          return state.response.when(
            loading: () => Center(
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
            success: (response) {
              return ListView.builder(
                itemCount: response.fields.length,
                itemBuilder: (context, index) {
                  final field = response.fields[index];

                  final value = switch (field.type) {
                    FormFieldType.number => field.intValues == null
                        ? ''
                        : field.intValues!.join(', '),
                    FormFieldType.text => field.textValues == null
                        ? ''
                        : field.textValues!.join(', '),
                  };

                  return ListTile(
                    title: Text(value),
                    subtitle: Text(field.name),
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
            onPressed: () async {},
            child: Text('Modifier'),
          ),
        ),
      ),
    );
  }

  Future<void> _edit() async {}
}
