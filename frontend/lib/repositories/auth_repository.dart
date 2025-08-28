import 'dart:convert';
import 'dart:developer';
import 'dart:async';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:hrflex/models/education.dart';
import 'package:hrflex/models/experience.dart';
import 'package:hrflex/models/overview.dart';
import 'package:hrflex/models/profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/models/work_experience.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/notification_service.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> companySignUp(Company company) async {
    var uri = Uri.parse("${_baseurl}/signUp");
    try {
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(company.toJson()),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final user = data['data'];
        log(user.toString());
        Company company = Company(
            id: user['_id'],
            Companyname: user["Companyname"],
            email: user["email"],
            isInitalSetup: user["isInitalSetup"]);

        LocalizationServices().addCompany(company);
        GlobalizationCompany.company = company;
        return true;
      } else if (response.statusCode == 400) {
        return "Already registered.";
      } else {
        return 'Unkown error';
      }
    } catch (e) {
      log("[Company Sign Up] $e");
      return "Server Error";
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
      final profile = data['profile'];

      String? playerId = await OneSignalNotificationServices().setupOneSignal();

      await updateNotificationId(user["_id"], playerId!, "comp");

      Company company = Company(
        id: user['_id'],
        Companyname: user["Companyname"],
        email: user["email"],
        isInitalSetup: user['isInitalSetup'],
        playerId: playerId,
      );
      LocalizationServices().addCompany(company);
      GlobalizationCompany.company = company;
      if (profile != null) {
        LocalizationServices()
            .addCompanyProfile(CompanyProfile.fromJson(profile));
        GlobalizationCompanyprofile.companyProfile =
            CompanyProfile.fromJson(profile);
      }

      await OneSignal.User.pushSubscription.optIn();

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
    var uri = Uri.parse("$_baseurl/employeeCreate");

    log(jsonEncode(employee).toString());

    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(employee.toJson()),
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      return true;
    } else if (response.statusCode == 400) {
      return "User Already Exists";
    } else {
      log(response.body.toString());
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
      LocalizationServices localizationServices = LocalizationServices();
      final data = jsonDecode(response.body);
      final user = data['employee'];
      final profile = data['profile'];

      String? playerId = await OneSignalNotificationServices().setupOneSignal();

      await updateNotificationId(user["_id"] ?? "", playerId!, "emp");

      Empoloyee employee = Empoloyee(
        id: user["_id"],
        employeeName: user['employeeName'],
        email: user["email"],
        gender: user["gender"],
        joinedAt: user["joinedAt"],
        designation: user["designation"],
        department: user["department"],
        company: user["company"],
        company_id: user["company_id"],
        role: user['role'],
        assignedLocationId: user['assigned_location_id'],
        assignedLocationName: user['assigned_location_name'],
        assignedShiftId: user['assigned_shift_id'],
        assignedShiftName: user['assigned_shift_name'],
        coordinates: Coordinates(
            longitude: user['coordinates']['longitude'],
            latitude: user['coordinates']['latitude']),
        playerId: "playerId",
      );
      localizationServices.addEmployee(employee);
      GlobalizationEmployee.employee = employee;

      final empProfile = data["empProfile"];

      log("employee Profile data ${empProfile.toString()}");

      ProfileAll profileAll = ProfileAll(
        profile: Profile(
            jobTitle: empProfile['profile']['job_title'] ?? "",
            jobDescription: empProfile['profile']['job_description'] ?? "",
            joining_date: empProfile['profile']['joining_date'].toString(),
            profile_image: empProfile['profile']['profile_image'] ?? ""),
        overview: Overview(
            employee_id: empProfile['overview']['employee_id'] ?? "",
            name: empProfile['overview']["name"] ?? "",
            phoneNo: empProfile['overview']["phone_no"] ?? "",
            email: empProfile['overview']["email"] ?? "",
            birthday: empProfile['overview']["birthday"] ?? "",
            gender: empProfile['overview']["gender"] ?? "",
            address: empProfile['overview']["address"] ?? "",
            skills: (empProfile['overview']["skills"] as List<dynamic>?)
                    ?.cast<String>() ??
                []),
        experience: Experience(
          workExperience:
              (empProfile['experience']['work_experience'] as List<dynamic>?)!
                  .map((item) => WorkExperience.fromJson(item))
                  .toList(),
          education: (empProfile['experience']['education'] as List<dynamic>?)!
              .map((item) => Education.fromJson(item))
              .toList(),
        ),
      );

      localizationServices.addempProfile(profileAll);
      GlobalizationProfile.Empprofile = profileAll;

      return [true, employee.role];
    } else if (response.statusCode == 401) {
      return ["wrong credentials"];
    } else if (response.statusCode == 404) {
      return ["User Not Found!"];
    } else {
      log(response.body);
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

  Future<bool> updateNotificationId(
      String id, String playerId, String role) async {
    final uri = Uri.parse("$_baseurl/setNotificationId");
    try {
      final response = await http.put(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"userId": id, "playerId": playerId, "role": role}),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log("error : $e");
      return false;
    }
  }

  Future<bool> removeEmployeePlayerId(String employeeId) async {
    final url = Uri.parse('$_baseurl/remove_playerId_employee/$employeeId');

    try {
      final response = await http.post(url);

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log("⚠️ Error removing Player ID: $e");
      return false;
    }
  }

  Future<bool> removeCompanyPlayerId(String companyId) async {
    final url = Uri.parse('$_baseurl/remove_playerId_Company/$companyId');

    try {
      final response = await http.post(url);
      if (response.statusCode == 200) {
        return true;
      } else {
        log('❌ Failed to remove employee player ID: ${response.body}');
        return false;
      }
    } catch (e) {
      log("⚠️ Error removing employee Player ID: $e");
      return false;
    }
  }
}
