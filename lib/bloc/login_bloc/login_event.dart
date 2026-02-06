part of 'login_bloc.dart';
abstract class LoginEvent {
  const LoginEvent();
}

class LoginValidateEvent extends LoginEvent{
   final String username ;
   final  String password ;
 const LoginValidateEvent(this.username, this.password);
}