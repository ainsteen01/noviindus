import 'dart:convert';

import '../../bloc/model/patient_model/patient_model.dart';
import "package:http/http.dart"as http;

import '../../bloc/model/patient_model/patient_model_success.dart';
class PatientRepository {
  Future<PatientModel> fetPatientList(String token) async {
    final uri = Uri.parse("https://flutter-amr.noviindus.in/api/PatientList");
    final request = await http.get(uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    print("fetPatientList ${request.statusCode}");
if(request.statusCode == 200){
  return PatientDataList(PatientSuccessModel.fromJson(jsonDecode(request.body)));
}else{
  return PatientDataFail("error");
    }
  }
}