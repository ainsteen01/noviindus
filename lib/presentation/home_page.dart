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
       backgroundColor: Colors.white,
       body: RefreshIndicator(
         onRefresh: () async {
           context.read<PatientBloc>().add(FetchPatientEvent(tok));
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
                               padding: const EdgeInsets.all(16),
                               decoration: BoxDecoration(
                                 color: Colors.white,
                                 borderRadius: BorderRadius.circular(12),
                                 boxShadow: [
                                   BoxShadow(
                                     color: Colors.black12,
                                     blurRadius: 6,
                                     spreadRadius: 2,
                                   ),
                                 ],
                               ),
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 mainAxisSize: MainAxisSize.min,
                                 children: [
                                   Text(
                                     patients[index].name,
                                     style: const TextStyle(
                                       color: Colors.blue,
                                       fontWeight: FontWeight.bold,
                                       fontSize: 18,
                                     ),
                                   ),
                                   const SizedBox(height: 8),
                                   _InfoRow(
                                     icon: Icons.call,
                                     iconColor: Colors.red,
                                     text: patients[index].phone,
                                   ),

                                   _InfoRow(
                                     icon: Icons.location_on_sharp,
                                     iconColor: Colors.red,
                                     text: patients[index].address,
                                   ),

                                   const SizedBox(height: 8),
                                   Row(
                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                     children: [
                                       Text("Total: ${patients[index].totalAmount}"),
                                       Text("Balance: ${patients[index].balanceAmount}"),
                                     ],
                                   ),

                                   const SizedBox(height: 4),
                                   Text(
                                     patients[index].payment,
                                     style: const TextStyle(
                                       fontWeight: FontWeight.w500,
                                     ),
                                   ),

                                   const SizedBox(height: 8),
                                   Align(
                                     alignment: Alignment.centerRight,
                                     child: Text(
                                       "View details",
                                       style: TextStyle(
                                         color: Colors.black87,
                                         fontWeight: FontWeight.w700,
                                       ),
                                     ),
                                   ),
                                 ],
                               ),
                             )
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
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String text;

  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}