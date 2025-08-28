import 'dart:convert';
import 'dart:developer';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hrflex/models/CompanyStats.dart';
import 'package:hrflex/models/profile_all.dart';

import 'package:http/http.dart' as http;

class DashboardRepo {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> get_company_dashBoard_data(String companyId) async {
    if (companyId == "") {
      return "Can not get Company id";
    }
    try {
      var uri = Uri.parse("$_baseurl/get_company_dashBoard_data/$companyId");

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final success = data['success'];
        final List<ProfileAll> employeeList = [];
        final List<ProfileAll> leavesList = [];
        final List<ProfileAll> breakEmployeeList = [];
        final List<ProfileAll> presentEmployeeList = [];

        for (var totalEmp in data['employee']) {
          final profile = ProfileAll.fromJson(totalEmp as Map<String, dynamic>);
          employeeList.add(profile);
        }

        for (var totalEmp in data['leaves']) {
          final profile = ProfileAll.fromJson(totalEmp as Map<String, dynamic>);
          leavesList.add(profile);
        }

        for (var totalEmp in data['breakEmployee']) {
          final profile = ProfileAll.fromJson(totalEmp as Map<String, dynamic>);
          breakEmployeeList.add(profile);
        }

        for (var totalEmp in data['presentEmployee']) {
          final profile = ProfileAll.fromJson(totalEmp as Map<String, dynamic>);
          presentEmployeeList.add(profile);
        }

        Companystats companystats = Companystats(
          employee: employeeList.length,
          leaves: leavesList.length,
          totalBreak: breakEmployeeList.length,
          totalPresent: presentEmployeeList.length,
        );

        return [
          success,
          companystats,
          employeeList,
          leavesList,
          breakEmployeeList,
          presentEmployeeList
        ];
      }
    } catch (e) {
      log("error $e");
      return ["Something went Wrong"];
    }
  }
}
