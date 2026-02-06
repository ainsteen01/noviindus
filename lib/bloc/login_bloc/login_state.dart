part of 'login_bloc.dart';


abstract class LoginState {}

class LoginInitialState extends LoginState{}

class LoginLoaderState extends LoginState{

}

class LoginSuccessState extends LoginState{
  final LoginSuccessModel loginSuccessModel;
   LoginSuccessState(this.loginSuccessModel);
}
class LoginFailsState extends LoginState{
  final LoginFailModel loginFail;
  LoginFailsState(this.loginFail);
}

class LoginFieldErrorState extends LoginState{
  final String error;
  LoginFieldErrorState(this.error);
}