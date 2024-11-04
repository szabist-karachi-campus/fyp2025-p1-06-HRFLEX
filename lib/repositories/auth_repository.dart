import 'dart:convert';

import 'package:hrflex/models/Company.dart';
import 'package:http/http.dart' as http;

class AuthRepository {
  final String _baseurl = "http://192.168.0.104:3000/api/";

  Future<bool> companySignUp(Company company) async {
    var uri = Uri.parse("${_baseurl}signUp");
    print(uri);
    print( jsonEncode(company.toJson()));
    final responce = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(company.toJson()),
    );

    if (responce.statusCode == 200) {
      print(responce.body);
      return true;

    } else {
      print(responce.statusCode);
      print(responce.body);
      return false;
    }
  }
}
