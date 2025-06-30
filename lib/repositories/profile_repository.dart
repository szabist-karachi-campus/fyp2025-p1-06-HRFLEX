import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ProfileRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> AddProfile(ProfileAll profile) async {
    var uri = Uri.parse("$_baseurl/empProfile");
    final response = await http
        .post(uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(profile.toJson()))
        .timeout(const Duration(seconds: 60));

    if (response.statusCode == 200) {
      log(response.statusCode.toString());
      return true;
    } else if (response.statusCode == 404) {
      return "User not Found";
    } else if (response.statusCode == 500) {
      return "Internal Server Error";
    } else {
      return "Something went Wrong";
    }
  }

  Future<dynamic> AddProfileImage(String userId, File imageFile) async {
    var uri = Uri.parse("$_baseurl/upload-profile-image");
    final request = http.MultipartRequest('POST', uri);

    // Adding the userId field
    request.fields['userId'] = userId;

    request.files
        .add(await http.MultipartFile.fromPath('profileImage', imageFile.path));

    try {
      final response = await request.send();

      // check response status
      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        final jsonResponse = json.decode(responseBody);
        final url = jsonResponse['url'];
        return [true, url];
      } else if (response.statusCode == 400) {
        return ["Incorrect Image Format must be (jpeg, png, jpg)"];
      } else {
        log("failed statuscode: ${response.statusCode}}");
        return ["Something went wrong"];
      }
    } catch (e) {
      log('error: $e');
      return ["Server Error"];
    }
  }

  Future<List<ProfileAll>> getEmployeeProfiles(String companyId) async {
    if (companyId == "") {
      return [];
    }
    final url =
        Uri.parse('$_baseurl/get_all_profiles/$companyId'); // API endpoint

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        log("[Profile Data] ${data}");

        if (data['success'] == true && data['profiles'] != null) {
          List<ProfileAll> profileAllList = [];
          for (var item in data["profiles"]) {
            final profile = ProfileAll.fromJson(item as Map<String, dynamic>);
            if (profile.overview.employee_id !=
                    GlobalizationEmployee.employee?.id ??
                true) {
              profileAllList.add(profile);
            }
          }

          return profileAllList;
        } else {
          throw Exception('No profiles found for company_id: $companyId');
        }
      } else if (response.statusCode == 404) {
        return [];
      } else {
        return [];
      }
    } catch (e) {
      log(e.toString());
      throw Exception('Error occurred: $e');
    }
  }

  Future<List<ProfileAll>> getProfilesByIds(
      String companyId, List<String> employeeIds) async {
    final url = Uri.parse('$_baseurl/get-profiles/$companyId');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'employeeIds': employeeIds}),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        if (json['success'] == true && json['profiles'] != null) {
          List<ProfileAll> profiles = (json['profiles'] as List)
              .map((item) => ProfileAll.fromJson(item))
              .toList();
          return profiles;
        }
      }

      return []; // return empty list if something goes wrong
    } catch (e) {
      print('Error fetching profiles: $e');
      rethrow;
    }
  }
}
