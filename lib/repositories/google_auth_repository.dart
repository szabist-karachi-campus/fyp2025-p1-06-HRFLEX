import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class GoogleAuth {
  GoogleSignIn _googleSignIn;
  final String _baseurl = "http://192.168.0.106:5001/api";

  GoogleAuth({
    required GoogleSignIn googleSignIn,
  }) : _googleSignIn = googleSignIn;

  Future<dynamic> signUpwithGoogle() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    try {
      final user = await _googleSignIn.signIn();
      if (user != null) {
        final GoogleSignInAuthentication googleAuth = await user.authentication;

        final uri = Uri.parse("$_baseurl/googel-SignUp");
        final response =
            await http.post(uri, body: {"token": googleAuth.idToken});
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final user = data['user'];
          Company company =
              Company(Companyname: user["Companyname"], email: "email");
          LocalizationServices().addCompany(company);
          GlobalizationCompany.company = company;
          log(response.body.toString());
          _prefs.setBool('Companylogined', true);

          return true;
        } else if (response.statusCode == 400) {
          return "user already exists";
        } else {
          return "unkown error";
        }
      } else {
        return "user not found";
      }
    } catch (e) {
      log(e.toString());
      return "server error";
    }
  }

  Future<dynamic> signInwithGoogle() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    try {
      final user = await _googleSignIn.signIn();
      if (user != null) {
        final GoogleSignInAuthentication googleAuth = await user.authentication;
        final uri = Uri.parse("$_baseurl/googel-SignIn");

        final response =
            await http.post(uri, body: {"token": googleAuth.idToken});

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final user = data['user'];
          Company company =
              Company(Companyname: user["Companyname"], email: "email");
          LocalizationServices().addCompany(company);
          GlobalizationCompany.company = company;
          log(response.body.toString());
          _prefs.setBool('Companylogined', true);

          return true;
        }
      }
    } catch (e) {
      log(e.toString());
      return "server error";
    }
  }

  Future<void> logoutGoogle() async {
    try {
      await _googleSignIn.signOut();
      print("User logged out successfully");
    } catch (error) {
      print("Error logging out: $error");
    }
  }
}
