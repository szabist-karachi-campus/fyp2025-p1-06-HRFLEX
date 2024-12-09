import 'dart:convert';
import 'dart:developer';
import 'dart:async';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> companySignUp(Company company) async {
    var uri = Uri.parse("${_baseurl}/signUp");
    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(company.toJson()),
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      log(response.body);
      return true;
    } else if (response.statusCode == 400) {
      return "Already registered.";
    } else {
      return 'Unkown error';
    }
  }

  Future<dynamic> companySignIn(String email, String password) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    var uri = Uri.parse("$_baseurl/signIn");
    final response = await http.post(
      uri,
      body: {"email": email, "password": password},
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final user = data['data'];
      log(user.toString());
      Company company = Company(
          id: user['_id'],
          Companyname: user["Companyname"],
          email: user["email"],
          isInitalSetup: user['isInitalSetup']);
      LocalizationServices().addCompany(company);

      GlobalizationCompany.company = company;
      return true;
    } else if (response.statusCode == 401) {
      return "wrong credentials";
    } else if (response.statusCode == 201) {
      return "email not verified";
    } else if (response.statusCode == 404) {
      return "user not found";
    } else {
      return "unknown error";
    }
  }

  Future<dynamic> createEmployee(Empoloyee employee) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    log(jsonEncode(employee.toJson()));
    var uri = Uri.parse("$_baseurl/employeeCreate");
    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(employee.toJson()),
        )
        .timeout(const Duration(seconds: 15));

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
    ).timeout(const Duration(seconds: 15));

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
      GlobalizationEmployee.employee = employee;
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

    final response = await http
        .post(uri, body: {'email': email}).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      return true;
    } else if (response.statusCode == 404) {
      return "User not found";
    } else {
      return "unkown error";
    }
  }

  Future<dynamic> generateOtp(String email) async {
    var uri = Uri.parse('$_baseurl/generateOtp');

    final response = await http
        .post(uri, body: {'email': email}).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      return true;
    } else if (response.statusCode == 404) {
      return "User not found";
    } else if (response.statusCode == 401) {
      return "OTP not match";
    } else if (response.statusCode == 403) {
      return "OTP Expired";
    } else {
      return "unkown error";
    }
  }

  Future<dynamic> verifyOtp(String otp, String email) async {
    var uri = Uri.parse("$_baseurl/verifyOtp");

    final response = await http.post(uri, body: {
      "email": email,
      "otp": otp
    }).timeout(const Duration(seconds: 15));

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
