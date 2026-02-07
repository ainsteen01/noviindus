import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noviindus/bloc/patient_bloc/patient_bloc.dart';
import 'package:noviindus/presentation/patient_detail_page.dart';
import 'package:noviindus/presentation/register_patient_page.dart';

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

   Widget build(BuildContext context) {
     return Scaffold(
       body: RefreshIndicator(
         onRefresh: () async {
           // Trigger refresh event
           context.read<PatientBloc>().add(FetchPatientEvent(tok));

           // Wait a bit for the refresh
           await Future.delayed(const Duration(seconds: 1));
         },
         child: Column(
           children: [
             const SizedBox(height: 50),
             BlocBuilder<PatientBloc, PatientState>(
               builder: (BuildContext context, PatientState state) {
                 if (state is PatientLoaderState) {
                   return const Expanded(
                     child: Center(
                       child: CircularProgressIndicator(),
                     ),
                   );
                 }

                 if (state is PatientSuccessState) {
                   var patients = state.patientDataList.patientSuccessModel.patient;

                   if (patients.isEmpty) {
                     return const Expanded(
                       child: Center(
                         child: Text("No patient data found"),
                       ),
                     );
                   }

                   return Expanded(
                     child: ListView.builder(
                       itemCount: patients.length,
                       itemBuilder: (BuildContext context, int index) {
                         return Padding(
                           padding: const EdgeInsets.all(15.0),
                           child: GestureDetector(
                             onTap: () {
                               Navigator.push(
                                 context,
                                 MaterialPageRoute(
                                   builder: (context) => PatientDetailPage(
                                     patients: patients,
                                     index: index,
                                   ),
                                 ),
                               );
                             },
                             child: Container(
                               padding: const EdgeInsets.all(10),
                               decoration: BoxDecoration(
                                 borderRadius: BorderRadius.circular(10),
                                 color: Colors.white,
                                 boxShadow: [
                                   BoxShadow(
                                     color: Colors.black12,
                                     blurRadius: 2,
                                     spreadRadius: 7,
                                   ),
                                 ],
                               ),
                               child: Column(
                                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Text(
                                     patients[index].name,
                                     style: const TextStyle(
                                       color: Colors.blue,
                                       fontWeight: FontWeight.w800,
                                       fontSize: 17,
                                     ),
                                   ),
                                   Row(
                                     children: [
                                       const Icon(Icons.call, color: Colors.red),
                                       Text(patients[index].phone),
                                     ],
                                   ),
                                   Row(
                                     children: [
                                       const Icon(Icons.location_on_sharp,
                                           color: Colors.red),
                                       Text(patients[index].address),
                                     ],
                                   ),
                                   Row(
                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                     crossAxisAlignment: CrossAxisAlignment.start,
                                     children: [
                                       Text("Total : ${patients[index].totalAmount}"),
                                       Text("Balance : ${patients[index].balanceAmount}"),
                                     ],
                                   ),
                                   Text(patients[index].payment),
                                   Row(
                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                     children: [
                                       const Spacer(flex: 1),
                                       const Text(
                                         "View details",
                                         style: TextStyle(
                                           color: Colors.black,
                                           fontWeight: FontWeight.w700,
                                         ),
                                       ),
                                     ],
                                   ),
                                 ],
                               ),
                             ),
                           ),
                         );
                       },
                     ),
                   );
                 }

                 if (state is PatientFailState) {
                   return const Expanded(
                     child: Center(
                       child: Text("No patient data found"),
                     ),
                   );
                 }

                 // Initial state - show loading or empty
                 return const Expanded(
                   child: Center(
                     child: CircularProgressIndicator(),
                   ),
                 );
               },
             ),
           ],
         ),
       ),
       floatingActionButton: FloatingActionButton.extended(
         onPressed: () => Navigator.push(
           context,
           MaterialPageRoute(builder: (context) => RegisterPatientScreen()),
         ),
         backgroundColor: Colors.green,
         foregroundColor: Colors.white,
         icon: const Icon(Icons.person_add),
         label: const Text("Register"),
         shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(50),
         ),
         elevation: 8,
       ),
     );
   }
}
