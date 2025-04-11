import 'dart:convert';
import 'dart:developer';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hrflex/models/Company_Intial_data.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:http/http.dart' as http;

class CompanyDataRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> addCompanyInitalData(
      CompanyInitalData companyInitalData) async {
    var uri = Uri.parse("$_baseurl/company-inital-config");

    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(companyInitalData.toJson()),
        )
        .timeout(const Duration(seconds: 40));

    log(jsonEncode(companyInitalData.toJson()));

    if (response.statusCode == 200) {
      return true;
    } else {
      log("-----------------${response.body}");
      return "Something went wrong";
    }
  }

  Future<dynamic> companyProfile(CompanyProfile companyProfile) async {
    var uri = Uri.parse("$_baseurl/company_profile");

    log("company profile-------- ${jsonEncode(companyProfile).toString()}");

    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(companyProfile.toJson()),
        )
        .timeout(const Duration(seconds: 15));

    log(jsonEncode(companyProfile.toJson()));

    if (response.statusCode == 200) {
      return true;
    } else {
      log("-----------------${response.body}");
      return "Something went wrong";
    }
  }

  Future<dynamic> companyProfileUpdate(CompanyProfile companyProfile) async {
    var uri = Uri.parse("$_baseurl/company_profile_update");

    final response = await http
        .put(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(companyProfile.toJson()),
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      return true;
    } else if (response.statusCode == 404) {
      return "User not Found";
    } else {
      return "Something went wrong";
    }
  }
}
