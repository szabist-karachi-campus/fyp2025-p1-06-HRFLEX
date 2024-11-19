import 'dart:convert';
import 'dart:developer';

import 'package:hrflex/models/Company.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  // final String _baseurl = "http://192.168.0.104:5000/api";
  // final String _baseurl = "http://192.168.238.236:5000/api";
  // final String _baseurl = "http://192.168.100.89:5000/api";
  // final String _baseurl = "http://172.16.152.27:5000/api" ;
  final String _baseurl = "http://192.168.100.239:5000/api";
  Future<dynamic> companySignUp(Company company) async {
    var uri = Uri.parse("${_baseurl}/signUp");
    final responce = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(company.toJson()),
    );

    if (responce.statusCode == 200) {
      log(responce.body);
      return true;
    } else {
      log(responce.statusCode.toString());
      log(responce.body);
      return false;
    }
  }

  Future<dynamic> companySignIn(String email, String password) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    var uri = Uri.parse("$_baseurl/signIn");
    final response = await http.post(
      uri,
      body: {"email": email, "password": password},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final user = data['data'];
      Company company =
          Company(Companyname: user["Companyname"], email: "email");
      LocalizationServices().addCompany(company);
      _prefs.setBool('Companylogined', true);
      return true;
    } else if (response.statusCode == 401) {
      return "wrong credentials";
    } else if (response.statusCode == 201) {
      return "email not verified";
    } else {
      return "unknown error";
    }
  }

  Future<dynamic> createEmployee(Empoloyee employee) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    log(jsonEncode(employee.toJson()));
    var uri = Uri.parse("$_baseurl/employeeCreate");
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(employee.toJson()),
    );

    if (response.statusCode == 200) {
      log("Loged in");
      return true;
    } else if (response.statusCode == 400) {
      return "User Already Exists";
    } else {
      return "Unknown error";
    }
  }

  Future<dynamic> employeeSignIn(String email, String password) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    var uri = Uri.parse("$_baseurl/employeeSignIn");
    final response = await http.post(
      uri,
      body: {"email": email, "password": password},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // log(data.toString());
      final user = data['data'];
      log(user.toString());

      Empoloyee employee = Empoloyee(
          employeeName: user['employeeName'],
          email: user["email"],
          gender: user["gender"],
          joinedAt: user["joinedAt"],
          designation: user["designation"],
          department: user["department"],
          company: user["company"],
          role: user['role']);
      LocalizationServices().addEmployee(employee);
      _prefs.setBool('EmployeeLogIn', true);
      return [true, employee.role];
    } else if (response.statusCode == 401) {
      return ["wrong credentials"];
    } else {
      log(response.statusCode.toString());
      return ["unknown error"];
    }
  }

  Future<dynamic> forgotPassword(String email) async {
    var uri = Uri.parse('$_baseurl/forgotPassword');

    final response = await http.post(uri, body: {'email': email});

    if (response.statusCode == 200) {
      return true;
    } else if (response.statusCode == 404) {
      return "User not found";
    } else {
      return false;
    }
  }

  Future<dynamic> otpVerification(String otp, String email) async {
    var uri = Uri.parse("$_baseurl/otpVerfication");

    final response = await http.post(uri, body: {"email": email, "otp": otp});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final user = data['role'];
      return [true, user];
    } else if (response.statusCode == 404) {
      return ["User not found"];
    } else if (response.statusCode == 401) {
      return ["OTP not matched"];
    } else if (response.statusCode == 403) {
      return ["OTP expired"];
    } else if (response.statusCode == 500) {
      return ["Server error"];
    } else {
      return ["Unknown Error"];
    }
  }
}
