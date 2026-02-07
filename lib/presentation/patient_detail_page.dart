import 'package:flutter/material.dart';
import 'package:noviindus/bloc/model/patient_model/patient_model_success.dart';

class PatientDetailPage extends StatefulWidget {
  final List<Patient> patients;
  final int index;
  const PatientDetailPage(  {super.key, required this.patients, required this.index});

  @override
  State<PatientDetailPage> createState() => _PatientDetailPageState();
}

class _PatientDetailPageState extends State<PatientDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Patient Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Row(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [ Icon(Icons.person),SizedBox(width: 20,), Text("Name : ${widget.patients[widget.index].name}")],),
           Row(children: [ Icon(Icons.call),SizedBox(width: 20,), Text("Phone : ${widget.patients[widget.index].phone}")],),
           Row(children: [ Icon(Icons.home), SizedBox(width: 20,),Text("Address : ${widget.patients[widget.index].address}")],),
           Row(children: [ Icon(Icons.home),SizedBox(width: 20,), Text("Balance : ${widget.patients[widget.index].balanceAmount}")
             ],),
            Divider(),
            Center(child: Text(textAlign: TextAlign.center,"Branch Info")),
            Row(children: [ Icon(Icons.map),SizedBox(width: 20,), Text("Balance : ${widget.patients[widget.index].branch.address}")],),
            Row(children: [ Icon(Icons.call),SizedBox(width: 20,), Text("Balance : ${widget.patients[widget.index].branch.phone}")],),
            Divider(),
            Text("Treatments"),
            Text(widget.patients[widget.index].patientdetailsSet[0].treatment.toString()),
            Row(children: [ Icon(Icons.person),SizedBox(width: 20,), Text("Male :${widget.patients[widget.index].patientdetailsSet[0].male}"),
              SizedBox(width: 20,),
              Icon(Icons.call), Text("Female : ${widget.patients[widget.index].patientdetailsSet[0].female  }")],),
            Divider(),
            Text("Billing summary"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [  Text("Total amount"), Text(widget.patients[widget.index].totalAmount.toString()) ]),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [  Text("Discount"), Text(widget.patients[widget.index].discountAmount.toString()) ]),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [  Text("Advance Paid"), Text(widget.patients[widget.index].advanceAmount.toString()) ]),
            Divider(),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [  Text("Balance Amount "), Text(widget.patients[widget.index].balanceAmount.toString()) ]),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [  Text("Payment Mode "), Text("CASH") ]),



         ]
        ),
      ),
    );
  }
}
