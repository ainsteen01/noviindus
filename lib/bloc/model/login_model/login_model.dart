import 'login_fail_model.dart';
import 'login_success_model.dart';

sealed class LoginModel {
  const LoginModel();
}

class LoginSuccessModel extends LoginModel{
  final LoginSuccess loginSuccess;
  const LoginSuccessModel(this.loginSuccess);
}

class LoginFailModel extends LoginModel{
  final LoginFail loginFail;
  const LoginFailModel(this.loginFail);
}
class LoginFieldError extends LoginModel{
  final String error;
  const LoginFieldError(this.error);
}

