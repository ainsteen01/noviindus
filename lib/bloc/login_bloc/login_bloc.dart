import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:noviindus/repository/login_repo/login_repository.dart';

import '../../model/login_model/login_model.dart';

part  'login_state.dart';
part  'login_event.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState>{
  final LoginRepository _loginRepository;
  LoginBloc(this._loginRepository):super(LoginInitialState()){
    on<LoginValidateEvent>((event , emit) async {
      if(event.username.isNotEmpty && event.password.isNotEmpty){
        emit(LoginLoaderState());
        final data = await _loginRepository.validateLogin(event.username, event.password);
        if(data is LoginSuccessModel){
          emit(LoginSuccessState(data));
        }else if ( data is LoginFailModel){
          emit(LoginFailsState(data));
        }
      }else{
        emit(LoginFieldErrorState("Empty fields not allowed"));
      }
    });
  }
}