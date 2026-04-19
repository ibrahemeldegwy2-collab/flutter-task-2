import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void onEmailChanged(String value) {
    final emailError = _getEmailError(value);
    final passwordError = _getPasswordError(state.password);

    final isValid = emailError == null && passwordError == null;

    emit(state.copyWith(
      email: value,
      emailError: emailError,
      passwordError: passwordError,
      isValid: isValid,
    ));
  }

  void onPasswordChanged(String value) {
    final emailError = _getEmailError(state.email);
    final passwordError = _getPasswordError(value);

    final isValid = emailError == null && passwordError == null;

    emit(state.copyWith(
      password: value,
      emailError: emailError,
      passwordError: passwordError,
      isValid: isValid,
    ));
  }

  String? _getEmailError(String email) {
    if (email.isEmpty) return null;
    if (!email.contains('@')) return 'Invalid email';
    return null;
  }

  String? _getPasswordError(String password) {
    if (password.isEmpty) return null;
    if (password.length < 6) return 'Password too short';
    return null;
  }
}