

import 'package:shared_preferences/shared_preferences.dart';

class SharedData {
  late SharedPreferences prefs;

  Future<void> saveToken(String token) async {
    prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<String?> getToken() async {
    prefs = await SharedPreferences.getInstance();
    final String? action = prefs.getString('token');
    return action;

  }


}
