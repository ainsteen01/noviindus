import 'package:flutter/material.dart';
import 'package:noviindus/bloc/login_bloc/login_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noviindus/presentation/home_page.dart';

import '../shared_data.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var data = SharedData();
  TextEditingController nameController = TextEditingController();
  TextEditingController pswController = TextEditingController();
  void showProgressDialog(BuildContext context){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 30,),
            Text("Please wait....", style: TextStyle(fontSize: 15),)
          ],
        ),
      );
    });
  }
  @override
  void initState() {

    super.initState();


  }
  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(

      listener: (BuildContext context, LoginState state) {

        if (state is LoginLoaderState) {
          showProgressDialog(context);
        }

        else if (state is LoginSuccessState) {

          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }

          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.loginSuccessModel.loginSuccess.message))
          );
          data.saveToken(state.loginSuccessModel.loginSuccess.token);

          Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context)=> HomePage())
          );
        }

        else if (state is LoginFailsState) {

          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }

          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.loginFail.loginFail.message))
          );
        }
        else if (state is LoginFieldErrorState) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error))
          );
        }
        // For any other state, do nothing
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset("assets/blur_img.png", height: 200,width: double.infinity,
            fit: BoxFit.fill,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Login or register to book your appointments",
              style: TextStyle(fontSize: 24,color: Color(0xFF404040),
                fontWeight: FontWeight.w700
              )),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Text("Email"),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade50,
                  hintText: "Enter username",
                  border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade50),
                    borderRadius: BorderRadius.circular(5)
                  )
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Text("Password"),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: TextField(
                controller: pswController,
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade50,
                    hintText: "Enter password",
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade50),
                        borderRadius: BorderRadius.circular(5)
                    )
                ),

              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(onPressed: (){
                  context.read<LoginBloc>().add(LoginValidateEvent(nameController.text, pswController.text));
                },
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        backgroundColor: Colors.green, foregroundColor: Colors.white),
                    child: Text("Login")),
              ),
            ),
            Spacer(flex: 1,),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(textAlign: TextAlign.center,"By creating or logging into an account you are agreeing with our Terms and Conditions and Privacy Policy."),
            ),
            SizedBox(height: 40,)
        ],
        ),
      ),
    );
  }
}
