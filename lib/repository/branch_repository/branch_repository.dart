import 'dart:convert';

import '../../bloc/model/branch_model/branch_model.dart';
import 'package:http/http.dart' as http;

import '../../bloc/model/branch_model/branch_success_model.dart';
class BranchRepository {

  Future<BranchModel> fetchBranch(String token) async {
    final uri = Uri.parse("https://flutter-amr.noviindus.in/api/BranchList");
    final request =await  http.get(uri,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },    );

    if(request.statusCode ==200){
      return BranchSuccess(BranchSuccessResponse.fromJson(jsonDecode(request.body)));
    }else{
      return BranchFail("Failed");
    }
  }
}