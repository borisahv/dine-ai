import 'package:app/domain/use_cases/auth/login.dart';
import 'package:app/presentation/pages/auth/login_page/login_page_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginPageBloc extends Cubit<LoginPageState> {
  final Login _login;

  LoginPageBloc({
    @factoryParam required LoginPageState initialState,
    required Login login,
  })  : _login = login,
        super(initialState);

  Future<void> login() async {
    emit(state.copyWith(progress: true));

    final email = state.fields.email.value!;
    final password = state.fields.password.value!;

    try {
      await _login(email, password);
    } finally {
      emit(state.copyWith(progress: false));
    }
  }

  set fields(LoginPageFormFields fields) =>
      emit(state.copyWith(fields: fields));
}
