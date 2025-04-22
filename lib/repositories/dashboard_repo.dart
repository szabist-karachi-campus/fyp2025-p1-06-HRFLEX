import 'dart:convert';
import 'dart:developer';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hrflex/models/CompanyStats.dart';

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

        log(data.toString());

        Companystats companystats = Companystats.fromJson(data);

        return [true, companystats];
      }
    } catch (e) {
      log("error $e");
      return ["Something went Wrong"];
    }
  }
}
