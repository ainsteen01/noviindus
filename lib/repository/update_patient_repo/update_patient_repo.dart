import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

import '../../model/pasient_update_model/patient_update_model.dart';
import '../../model/pasient_update_model/patient_update_success.dart';

class UserUpdateRepository {
  Future<PatientUpdateModel> updateUser({
    required String token,
    required String name,
    required String executive,
    required String payment,
    required String phone,
    required String address,
    required double totalAmount,
    required double discountAmount,
    required double advanceAmount,
    required double balanceAmount,
    required DateTime dateAndTime,
    required String branch,
    required List<int> male,
    required List<int> female,
    required List<int> treatments,
  }) async {
    final uri = Uri.parse(
        "https://flutter-amr.noviindus.in/api/PatientUpdate"
    );

    final request = http.MultipartRequest('POST', uri);
    request.headers['Authorization'] = 'Bearer $token';

    request.headers['Content-Type'] = 'multipart/form-data';
    final dateFormat = DateFormat('dd/MM/yyyy-hh:mm a');
    final formattedDate = dateFormat.format(dateAndTime);
    final maleString = male.isEmpty ? '[]' : '[${male.join(',')}]';
    final femaleString = female.isEmpty ? '[]' : '[${female.join(',')}]';
    final treatmentsString = treatments.isEmpty ? '' : treatments.join(', ');
    final totalAmountInt = totalAmount.toInt();
    final discountAmountInt = discountAmount.toInt();
    final advanceAmountInt = advanceAmount.toInt();
    final balanceAmountInt = balanceAmount.toInt();

    request.fields['id'] = '3716';
    request.fields['name'] = name;
    request.fields['excecutive'] = "33";
    request.fields['payment'] = payment;
    request.fields['phone'] = phone;
    request.fields['address'] = address;
    request.fields['total_amount'] = totalAmountInt.toString();
    request.fields['discount_amount'] = discountAmountInt.toString();
    request.fields['advance_amount'] = advanceAmountInt.toString();
    request.fields['balance_amount'] = balanceAmountInt.toString();
    request.fields['date_nd_time'] = formattedDate;
    request.fields['branch'] = branch;
    request.fields['male'] = maleString;
    request.fields['female'] = femaleString;
    request.fields['treatments'] = treatmentsString;



    try {
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
print(responseBody);
print(maleString);
      if (response.statusCode == 200) {
        try {
          final jsonData = jsonDecode(responseBody);
          return PatientUpdateSuccess(PatientUpdate.fromJson(jsonData));
        } catch (e) {

          if (responseBody.contains('<html>') || responseBody.contains('ValueError')) {
            return PatientUpdateFail("Backend error: Received HTML error page. Check server logs.");
          }
          return PatientUpdateFail("Invalid JSON response: $responseBody");
        }
      } else {
        if (responseBody.contains('<html>')) {
          final errorMatch = RegExp(r'<title>([^<]+)</title>').firstMatch(responseBody);
          final error = errorMatch != null ? errorMatch.group(1) : 'Backend error';
          return PatientUpdateFail("Backend error: $error");
        }
        return PatientUpdateFail("Error ${response.statusCode}: $responseBody");
      }
    } catch (e) {
      return PatientUpdateFail("Network error: $e");
    }
  }
}