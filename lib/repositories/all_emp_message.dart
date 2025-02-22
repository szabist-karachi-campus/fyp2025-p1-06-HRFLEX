import "dart:convert";
import "dart:developer";

import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:hrflex/models/Employee.dart";
import "package:hrflex/screens/employee/employee.dart";
import "package:http/http.dart" as http;

class AllEmpMessage {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<List<Empoloyee>> all_emp_message(String companyId) async {
    final url = Uri.parse('$_baseurl/all_employee/$companyId');

    final response = await http.post(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // log(data.toString());

      log(data['data'].toString());

      if (data['success'] == true && data["data"] != null) {
        List<Empoloyee> employees = [];
        for (var item in data["data"]) {
          employees.add(Empoloyee.fromJson(item as Map<String, dynamic>));
        }

        log(employees.toString());
        return employees;
      }
    }
    return [];
  }
}
