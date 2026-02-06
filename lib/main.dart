import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noviindus/bloc/login_bloc/login_bloc.dart';
import 'package:noviindus/bloc/patient_bloc/patient_bloc.dart';
import 'package:noviindus/presentation/login_screen.dart';
import 'package:noviindus/repository/login_repo/login_repository.dart';
import 'package:noviindus/repository/patient_repository/patient_repository.dart';

void main() {
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_)=> PatientRepository()),
        RepositoryProvider(create: (_) => LoginRepository()),

      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => LoginBloc(context.read<LoginRepository>()),
          ),
          BlocProvider(
            create: (context) => PatientBloc(context.read<PatientRepository>()),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Noviindus',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginScreen()
    );
  }
}

