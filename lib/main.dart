import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noviindus/bloc/branch_bloc/branch_bloc.dart';
import 'package:noviindus/bloc/login_bloc/login_bloc.dart';
import 'package:noviindus/bloc/patient_bloc/patient_bloc.dart';
import 'package:noviindus/bloc/treatment_bloc/treatment_bloc.dart';
import 'package:noviindus/bloc/update_bloc/update_bloc.dart';
import 'package:noviindus/presentation/login_screen.dart';
import 'package:noviindus/repository/branch_repository/branch_repository.dart';
import 'package:noviindus/repository/login_repo/login_repository.dart';
import 'package:noviindus/repository/patient_repository/patient_repository.dart';
import 'package:noviindus/repository/treatment_repo/treatment_repo.dart';
import 'package:noviindus/repository/update_patient_repo/update_patient_repo.dart';

void main() {
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_)=> PatientRepository()),
        RepositoryProvider(create: (_) => LoginRepository()),
        RepositoryProvider(create: (_) => BranchRepository()),
        RepositoryProvider(create: (_) => TreatmentRepo()),
        RepositoryProvider(create: (_) => UserUpdateRepository()),

      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => LoginBloc(context.read<LoginRepository>()),
          ),
          BlocProvider(
            create: (context) => PatientBloc(context.read<PatientRepository>()),
          ),
          BlocProvider(
            create: (context) => BranchBloc(context.read<BranchRepository>()),
          ),
          BlocProvider(
            create: (context) => TreatmentBloc(context.read<TreatmentRepo>()),
          ),
          BlocProvider(
            create: (context) => UpdateBloc(context.read<UserUpdateRepository>()),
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

