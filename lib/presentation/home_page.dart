import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noviindus/bloc/patient_bloc/patient_bloc.dart';

import '../shared_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   String tok = "";
  @override
  void initState() {
    super.initState();
   fetchToken();
  }
  Future<void> fetchToken() async {
    var data = SharedData();
    var number = await data.getToken();
    print(number);
    setState(() {
      tok = number.toString();
    });
    context.read<PatientBloc>().add(FetchPatientEvent(tok));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
    );
  }
}
