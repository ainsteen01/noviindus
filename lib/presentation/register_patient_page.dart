import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noviindus/bloc/branch_bloc/branch_bloc.dart';
import 'package:noviindus/bloc/treatment_bloc/treatment_bloc.dart';
import 'package:noviindus/bloc/update_bloc/update_bloc.dart';

import '../model/branch_model/branch_success_model.dart';
import '../shared_data.dart';

class RegisterPatientScreen extends StatefulWidget {
  const RegisterPatientScreen({super.key});

  @override
  State<RegisterPatientScreen> createState() => _RegisterPatientScreenState();
}

class _RegisterPatientScreenState extends State<RegisterPatientScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final executiveCtrl = TextEditingController();
  final totalCtrl = TextEditingController();
  final discountCtrl = TextEditingController();
  final advanceCtrl = TextEditingController();
  final balanceCtrl = TextEditingController();
  int? selectedBranchId;
  String? selectedLocation;
  String? selectedPayment;
  DateTime? selectedDateTime;
  String tok = "";
  String? selectedBranch;

  final maleTreatments = <int>[];
  final femaleTreatments = <int>[];

  Map<int, double> treatmentPrices = {};

  @override
  void initState() {
    super.initState();
    totalCtrl.text = "0";
    discountCtrl.text = "0";
    advanceCtrl.text = "0";
    balanceCtrl.text = "0";
    fetchToken();
  }

  Future<void> fetchToken() async {
    var data = SharedData();
    var number = await data.getToken();
    setState(() {
      tok = number.toString();
    });
    context.read<BranchBloc>().add(BranchFetchEvent(number.toString()));
    context.read<TreatmentBloc>().add(TreatmentFetchEvent(number.toString()));
  }

  void calculateTotalFromTreatments() {
    double total = 0;

    for (var id in maleTreatments) {
      if (treatmentPrices.containsKey(id)) {
        total += treatmentPrices[id]!;
      }
    }

    for (var id in femaleTreatments) {
      if (treatmentPrices.containsKey(id)) {
        total += treatmentPrices[id]!;
      }
    }

    totalCtrl.text = total.toStringAsFixed(2);
    calculateBalance();
  }

  void calculateBalance() {
    final total = double.tryParse(totalCtrl.text) ?? 0;
    final discount = double.tryParse(discountCtrl.text) ?? 0;
    final advance = double.tryParse(advanceCtrl.text) ?? 0;

    final balance = total - discount - advance;
    balanceCtrl.text = balance.toStringAsFixed(2);
  }

  Future<void> pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    setState(() {
      selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void submit() {
    debugPrint("SUBMIT CLICKED");
    if (!_formKey.currentState!.validate()) return;

    if (selectedBranchId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Select branch')));
      return;
    }

    if (selectedPayment == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Select payment method')));
      return;
    }

    if (maleTreatments.isEmpty && femaleTreatments.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Select treatments')));
      return;
    }

    final allTreatments = {...maleTreatments, ...femaleTreatments}.toList();

    context.read<UpdateBloc>().add(
      PatientUpdateEvent(
        token: tok,
        name: nameCtrl.text,
        executive: executiveCtrl.text,
        payment: selectedPayment.toString(),
        phone: phoneCtrl.text,
        address: addressCtrl.text,
        totalAmount: double.parse(totalCtrl.text),
        discountAmount: double.parse(discountCtrl.text),
        advanceAmount: double.parse(advanceCtrl.text),
        balanceAmount: double.parse(balanceCtrl.text),
        dateAndTime: selectedDateTime!,
        branch: selectedBranchId.toString(),
        male: maleTreatments,
        female: femaleTreatments,
        treatments: allTreatments,
      ),
    );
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
    return MultiBlocListener(
      listeners: [
        BlocListener<UpdateBloc, UpdateState>(
          listener: (BuildContext context, UpdateState state) {
            if(state is PatientUpdateLoaderState){
              showProgressDialog(context);
            }else if(state is PatientUpdateSuccessState){
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.patientDataList.patientUpdate.message)));
              Navigator.pop(context);
            }else if(state is PatientUpdateFailsState){
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            }


            if (state is PatientUpdateFieldErrorState) {
              print(state.error);
            }
          },
        ),
        BlocListener<TreatmentBloc, TreatmentState>(
          listener: (BuildContext context, TreatmentState state) {
            if (state is TreatmentSuccessState) {
              for (var treatment in state.treatmentSuccess.treatmentsSuccessResponse.treatments) {
                treatmentPrices[treatment.id] = double.parse(treatment.price);
              }
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Register Patient')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                buildPatientDetails(),
                buildDateTime(),
                buildBranchLocation(),
                buildTreatments(),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Payment Method',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                    DropdownMenuItem(value: 'Card', child: Text('Card')),
                    DropdownMenuItem(value: 'UPI', child: Text('UPI')),
                  ],
                  onChanged: (value) {
                    selectedPayment = value;
                  },
                  validator: (v) => v == null ? 'Select payment method' : null,
                ),
                const SizedBox(height: 16),
                buildPayment(),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: submit,
                    child: const Text('Register Patient'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildPatientDetails() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            textField(nameCtrl, 'Name'),
            textField(phoneCtrl, 'Phone', isNumber: true),
            textField(addressCtrl, 'Address', maxLines: 3),
            textField(executiveCtrl, 'Executive'),
          ],
        ),
      ),
    );
  }

  Widget buildDateTime() {
    return Card(
      child: ListTile(
        title: const Text('Date & Time'),
        subtitle: Text(
          selectedDateTime == null
              ? 'Select date and time'
              : selectedDateTime.toString(),
        ),
        trailing: const Icon(Icons.calendar_today),
        onTap: pickDateTime,
      ),
    );
  }

  Widget buildBranchLocation() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            BlocBuilder<BranchBloc, BranchState>(
              builder: (BuildContext context, BranchState state) {
                if (state is BranchSuccessState) {
                  List<Branch> branches =
                      state.branchSuccess.branchSuccessResponse.branches;

                  return DropdownButtonFormField<Branch>(
                    decoration: InputDecoration(labelText: 'Branch'),
                    items: branches.map((branch) {
                      return DropdownMenuItem<Branch>(
                        value: branch,
                        child: Text(branch.name),
                      );
                    }).toList(),
                    onChanged: (Branch? selected) {
                      if (selected != null) {
                        selectedBranchId = selected.id;
                        selectedBranch = selected.name;
                      }
                    },
                    validator: (Branch? value) =>
                    value == null ? 'Select branch' : null,
                  );
                }
                return SizedBox.shrink();
              },
            ),
            const SizedBox(height: 12),
            BlocBuilder<BranchBloc, BranchState>(
              builder: (BuildContext context, BranchState state) {
                if (state is BranchSuccessState) {
                  List<Branch> branches =
                      state.branchSuccess.branchSuccessResponse.branches;

                  return DropdownButtonFormField<Branch>(
                    decoration: InputDecoration(labelText: 'Location'),
                    items: branches.map((branch) {
                      return DropdownMenuItem<Branch>(
                        value: branch,
                        child: Text(branch.location),
                      );
                    }).toList(),
                    onChanged: (Branch? selected) {
                      if (selected != null) {
                        selectedLocation = selected.location;
                      }
                    },
                    validator: (Branch? value) =>
                    value == null ? 'Select location' : null,
                  );
                }
                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTreatments() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<TreatmentBloc, TreatmentState>(
          builder: (context, state) {
            if (state is! TreatmentSuccessState) return const SizedBox();

            final treatments =
                state.treatmentSuccess.treatmentsSuccessResponse.treatments;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Male Treatments',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                ...treatments.map((t) {
                  final isSelected = maleTreatments.contains(t.id);

                  return CheckboxListTile(
                    title: Text(t.name),
                    subtitle: Text('${t.duration} • ₹${t.price}'),
                    secondary: Text(
                      '₹${t.price}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
                      ),
                    ),
                    value: isSelected,
                    activeColor: Colors.blue,
                    checkColor: Colors.white,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          maleTreatments.clear();
                          maleTreatments.add(t.id);
                        } else {
                          maleTreatments.remove(t.id);
                        }

                        calculateTotalFromTreatments();
                      });
                    },
                  );
                }),

                const SizedBox(height: 16),

                const Text(
                  'Female Treatments',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                ...treatments.map((t) {
                  final isSelected = femaleTreatments.contains(t.id);

                  return CheckboxListTile(
                    title: Text(t.name),
                    subtitle: Text('${t.duration} • ₹${t.price}'),
                    secondary: Text(
                      '₹${t.price}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.pink[700],
                      ),
                    ),
                    value: isSelected,
                    activeColor: Colors.pink,
                    checkColor: Colors.white,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          femaleTreatments.clear();
                          femaleTreatments.add(t.id);
                        } else {
                          femaleTreatments.remove(t.id);
                        }

                        calculateTotalFromTreatments();
                      });
                    },
                  );
                }),

                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Selected: ${maleTreatments.length + femaleTreatments.length}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Amount: ₹${totalCtrl.text}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green[700],
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }


  Widget buildPaymentMethod() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Payment Method',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: const Text('Cash'),
                    leading: Radio<String>(
                      value: 'Cash',
                      groupValue: selectedPayment,
                      onChanged: (value) {
                        setState(() {
                          selectedPayment = value;
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: const Text('Card'),
                    leading: Radio<String>(
                      value: 'Card',
                      groupValue: selectedPayment,
                      onChanged: (value) {
                        setState(() {
                          selectedPayment = value;
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: const Text('UPI'),
                    leading: Radio<String>(
                      value: 'UPI',
                      groupValue: selectedPayment,
                      onChanged: (value) {
                        setState(() {
                          selectedPayment = value;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPayment() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: totalCtrl,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Total Amount',
                border: OutlineInputBorder(),
                prefixText: '₹ ',
              ),
            ),
            const SizedBox(height: 12),
            textField(
              discountCtrl,
              'Discount Amount',
              isNumber: true,
              onChange: (_) => calculateBalance(),
            ),
            textField(
              advanceCtrl,
              'Advance Amount',
              isNumber: true,
              onChange: (_) => calculateBalance(),
            ),
            TextFormField(
              controller: balanceCtrl,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Balance Amount',
                border: OutlineInputBorder(),
                prefixText: '₹ ',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textField(
      TextEditingController controller,
      String label, {
        bool isNumber = false,
        bool readOnly = false,
        int maxLines = 1,
        Function(String)? onChange,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        readOnly: readOnly,
        maxLines: maxLines,
        onChanged: onChange,
        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          prefixText: isNumber ? '₹ ' : null,
        ),
      ),
    );
  }
}


