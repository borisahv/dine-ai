import 'dart:async';

import 'package:app/di.dart';
import 'package:app/domain/repositories/form_repository.dart';
import 'package:app/presentation/helpers.dart';
import 'package:app/presentation/pages/response/response_form_page/response_form_page_bloc.dart';
import 'package:app/presentation/pages/response/response_form_page/response_form_page_state.dart';
import 'package:app/presentation/types/form_field_state.dart';
import 'package:app/presentation/widgets/form/text_field.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

@RoutePage()
class ResponseFormPage extends StatefulWidget implements AutoRouteWrapper {
  final String organizationId;
  final String projectId;
  final ({String id, String name}) form;

  const ResponseFormPage({
    super.key,
    required this.organizationId,
    required this.projectId,
    required this.form,
  });

  @override
  State<ResponseFormPage> createState() => _ResponseFormPageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return getIt<ResponseFormPageBloc>(
          param1: ResponseFormPageState(
            form: AsyncSnapshot.waiting(),
            submitting: false,
          ),
        );
      },
      child: this,
    );
  }
}

class _ResponseFormPageState extends State<ResponseFormPage> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();
    unawaited(
      context.read<ResponseFormPageBloc>().loadInitialData(
            widget.organizationId,
            widget.projectId,
            widget.form.id,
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
      body: BlocBuilder<ResponseFormPageBloc, ResponseFormPageState>(
        builder: (context, state) {
          return state.form.when(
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
                          context.read<ResponseFormPageBloc>().loadInitialData(
                                widget.organizationId,
                                widget.projectId,
                                widget.form.id,
                              ),
                        );
                      },
                      child: Text('Actualiser'),
                    ),
                  ],
                ),
              );
            },
            data: (form) {
              if (form == null) {
                throw UnimplementedError();
              }

              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsetsDirectional.only(top: 16),
                      child: FormBuilder(
                        key: _formKey,
                        onChanged: () {},
                        child: _FieldsBuilder(fields: form.fields),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: state.submitting ? null : _submit,
                        child: Text('Enregistrer'),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.saveAndValidate() != true) return;

    try {
      await context.read<ResponseFormPageBloc>().submit(
            widget.organizationId,
            widget.projectId,
            widget.form.id,
            _formKey.currentState!.value,
          );
    } catch (error) {
      if (!mounted) return;
      showFormErrors(context: context, formKey: _formKey, error: error);
    }
  }
}

class _FieldBuilder extends StatelessWidget {
  final Field field;

  const _FieldBuilder({required this.field});

  @override
  Widget build(BuildContext context) {
    return DmsTextField(
      field: DmsFormFieldState(
        name: field.id,
        validator: FormBuilderValidators.compose([
          if (field.mandatory) FormBuilderValidators.required(),
        ]),
      ),
      labelText: field.name,
    );
  }
}

class _FieldsBuilder extends StatelessWidget {
  final List<Field> fields;

  const _FieldsBuilder({required this.fields});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        for (final field in fields)
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 16,
            ),
            child: _FieldBuilder(
              field: field,
            ),
          ),
      ],
    );
  }
}
