import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../model/treatment_model/treatment_model.dart';
import '../../model/treatment_model/treatment_success_model.dart';

class TreatmentRepo {

  Future<TreatmentModel> fetchTreatment(String token) async {
    final uri = Uri.parse("https://flutter-amr.noviindus.in/api/TreatmentList");
    final request =await  http.get(uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (request.statusCode == 200) {
      return TreatmentSuccess(
        TreatmentsSuccessResponse.fromJson(jsonDecode(request.body)),
        <int>{},
      );
    } else {
      return TreatmentFail("Failed");
    }

  }
}