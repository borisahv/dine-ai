import 'package:app/di.dart';
import 'package:app/presentation/helpers.dart';
import 'package:app/presentation/pages/auth/login_page/login_page_bloc.dart';
import 'package:app/presentation/pages/auth/login_page/login_page_state.dart';
import 'package:app/presentation/router.gr.dart';
import 'package:app/presentation/types/form_field_state.dart';
import 'package:app/presentation/widgets/form/password_field.dart';
import 'package:app/presentation/widgets/form/text_field.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:gap/gap.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

@RoutePage()
class LoginPage extends StatefulWidget implements AutoRouteWrapper {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return getIt<LoginPageBloc>(
          param1: LoginPageState(
            progress: false,
            fields: LoginPageFormFields(
              email: DmsFormFieldState(
                name: 'email',
                validator: FormBuilderValidators.required(),
                value: 'first@admin.com',
              ),
              password: DmsFormFieldState(
                name: 'password',
                validator: FormBuilderValidators.required(),
                value: 'first@admin.com',
              ),
            ),
          ),
        );
      },
      child: this,
    );
  }
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Connexion'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: FormBuilder(
                key: _formKey,
                onChanged: () {
                  _formKey.currentState!.save();
                  final value = _formKey.currentState!.value;
                  final bloc = context.read<LoginPageBloc>();

                  bloc.fields = bloc.state.fields.copyWith(
                    email: bloc.state.fields.email.copyWith(
                      value: value[bloc.state.fields.email.name] as String?,
                    ),
                    password: bloc.state.fields.password.copyWith(
                      value: value[bloc.state.fields.password.name] as String?,
                    ),
                  );
                },
                child: BlocBuilder<LoginPageBloc, LoginPageState>(
                  builder: (context, state) {
                    return Column(
                      spacing: 16,
                      children: [
                        Gap(16),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            horizontal: 16,
                          ),
                          child: DmsTextField(
                            field: state.fields.email,
                            labelText: 'Email',
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            horizontal: 16,
                          ),
                          child: DmsPasswordField(
                            field: state.fields.password,
                            labelText: 'Mot de passe',
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: _login, child: Text('Connexion')),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _login() async {
    if (_formKey.currentState?.saveAndValidate() != true) return;

    try {
      await context.read<LoginPageBloc>().login();

      if (!mounted) return;
      AutoRouter.of(context)
          .pushAndPopUntil(ProjectListRoute(), predicate: (_) => false);
    } catch (error) {
      if (!mounted) return;
      showFormErrors(context: context, formKey: _formKey, error: error);
    }
  }
}
