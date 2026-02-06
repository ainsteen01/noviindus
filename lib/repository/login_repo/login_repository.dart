import 'dart:convert';

import 'package:noviindus/bloc/model/login_model/login_success_model.dart';
import '../../bloc/model/login_model/login_fail_model.dart';
import '../../bloc/model/login_model/login_model.dart';
import 'package:http/http.dart'as http;
class LoginRepository {

  Future<LoginModel> validateLogin(String name , String psw) async {
    final uri = Uri.parse("https://flutter-amr.noviindus.in/api/Login");
    final request = await http.post(uri ,
    body: {
      "username":name,
      "password":psw
    },
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",    }
    );
    print(request.body);
    var data = jsonDecode(request.body);
    var m = data.toString();
    if(request.statusCode == 200 && m.contains("Logged in successfull")){
      return LoginSuccessModel(LoginSuccess.fromJson(data));
    }else{
      return LoginFailModel(LoginFail.fromJson(data));
    }

  }
}