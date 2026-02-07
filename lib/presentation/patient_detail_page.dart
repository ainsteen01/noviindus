import 'package:flutter/material.dart';

import '../model/patient_model/patient_model_success.dart';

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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Patient Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Patient Info", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(children: [Icon(Icons.person, color: Colors.blue), const SizedBox(width: 12), Expanded(child: Text("Name: ${widget.patients[widget.index].name}"))]),
                    const SizedBox(height: 8),
                    Row(children: [Icon(Icons.call, color: Colors.green), const SizedBox(width: 12), Expanded(child: Text("Phone: ${widget.patients[widget.index].phone}"))]),
                    const SizedBox(height: 8),
                    Row(children: [Icon(Icons.home, color: Colors.orange), const SizedBox(width: 12), Expanded(child: Text("Address: ${widget.patients[widget.index].address}"))]),
                    const SizedBox(height: 8),
                    Row(children: [Icon(Icons.account_balance_wallet, color: Colors.red), const SizedBox(width: 12), Expanded(child: Text("Balance: ${widget.patients[widget.index].balanceAmount}"))]),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Branch Info", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(children: [Icon(Icons.map, color: Colors.blueGrey), const SizedBox(width: 12), Expanded(child: Text("Address: ${widget.patients[widget.index].branch.address}"))]),
                    const SizedBox(height: 8),
                    Row(children: [Icon(Icons.call, color: Colors.green), const SizedBox(width: 12), Expanded(child: Text("Phone: ${widget.patients[widget.index].branch.phone}"))]),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Treatments", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(widget.patients[widget.index].patientdetailsSet[0].treatment.toString(), style: const TextStyle(fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.male, color: Colors.blue),
                        const SizedBox(width: 8),
                        Text("Male: ${widget.patients[widget.index].patientdetailsSet[0].male}"),
                        const SizedBox(width: 24),
                        Icon(Icons.female, color: Colors.pink),
                        const SizedBox(width: 8),
                        Text("Female: ${widget.patients[widget.index].patientdetailsSet[0].female}"),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Billing Summary", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Total Amount"), Text("${widget.patients[widget.index].totalAmount}")]),
                    const SizedBox(height: 8),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Discount"), Text("${widget.patients[widget.index].discountAmount}")]),
                    const SizedBox(height: 8),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Advance Paid"), Text("${widget.patients[widget.index].advanceAmount}")]),
                    const SizedBox(height: 8),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Balance Amount"), Text("${widget.patients[widget.index].balanceAmount}")]),
                    const SizedBox(height: 8),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Payment Mode"), Text("CASH")]),
                  ],
                ),
              ),
            ),
          ],
        ),
      )
      ,
    );
  }
}
