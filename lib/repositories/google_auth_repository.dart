import 'dart:convert';
import 'dart:developer';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:http/http.dart' as http;
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/notification_service.dart';

class GoogleAuth {
  GoogleSignIn _googleSignIn;
  final String? _baseurl = dotenv.env['BASEURL'];

  GoogleAuth({
    required GoogleSignIn googleSignIn,
  }) : _googleSignIn = googleSignIn;

  Future<dynamic> signUpwithGoogle() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    try {
      final user = await _googleSignIn.signIn();
      if (user != null) {
        final GoogleSignInAuthentication googleAuth = await user.authentication;

        final uri = Uri.parse("$_baseurl/google-SignUp");
        final response =
            await http.post(uri, body: {"token": googleAuth.idToken});
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final user = data['user'];
          Company company = Company(
              id: user['_id'],
              Companyname: user["Companyname"],
              email: user["email"],
              isInitalSetup: user["isInitalSetup"]);

          LocalizationServices().addCompany(company);
          GlobalizationCompany.company = company;
          log(response.body.toString());
          _prefs.setBool('Companylogined', true);

          return true;
        } else if (response.statusCode == 400) {
          await _googleSignIn.signOut();
          return "user already exists";
        } else {
          final isSignIn = await _googleSignIn.isSignedIn();
          if (isSignIn) {
            await _googleSignIn.signOut();
          }
          return "unkown error";
        }
      } else {
        return "user not found";
      }
    } catch (e) {
      log(e.toString());
      return "Server Error";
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
          final profile = data['profile'];

          // CompanyProfile companyProfile = CompanyProfile.fromJson(profile);

          String? playerId =
              await OneSignalNotificationServices().setupOneSignal();

          await OneSignal.User.pushSubscription.optIn();

          await AuthRepository()
              .updateNotificationId(user["_id"] ?? "", playerId!, "comp");

          Company company = Company(
            id: user['_id'],
            Companyname: user["Companyname"],
            email: user["email"],
            isInitalSetup: user["isInitalSetup"],
            playerId: playerId,
          );

          LocalizationServices().addCompany(company);
          GlobalizationCompany.company = company;
          LocalizationServices()
              .addCompanyProfile(CompanyProfile.fromJson(profile));

          GlobalizationCompanyprofile.companyProfile =
              CompanyProfile.fromJson(profile);
          _prefs.setBool('Companylogined', true);
          return true;
        } else if (response.statusCode == 400) {
          await _googleSignIn.signOut();
          return "user not found";
        } else if (response.statusCode == 404) {
          final isSignIn = await _googleSignIn.isSignedIn();
          if (isSignIn) {
            await _googleSignIn.signOut();
          }
          return "something went wrong";
        }
      }
    } catch (e) {
      await _googleSignIn.signOut();

      log(e.toString());
      return "$e";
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
