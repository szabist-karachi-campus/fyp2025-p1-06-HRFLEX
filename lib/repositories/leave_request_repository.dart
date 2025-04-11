import 'dart:developer';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hrflex/models/leave_request.dart';
import 'package:http/http.dart' as http;
import 'dart:convert'; // Required for jsonEncode

class LeaveRequestRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> sentLeaveRequest(
      String employee_id, String body, String time) async {
    final uri = Uri.parse("$_baseurl/leave_request");

    final data = jsonEncode({
      // Convert the map to a JSON string
      "employeeId": employee_id,
      "leaveDetails": body,
      "time": time,
    });

    log(data);

    try {
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              // Convert the map to a JSON string
              "employeeId": employee_id,
              "leaveDetails": body,
              "time": time,
            }),
          )
          .timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 400) {
        return "All fields required";
      } else if (response.statusCode == 404) {
        return "Employee not found";
      } else {
        return "Unknown Error";
      }
    } catch (e) {
      return "Error: $e";
    }
  }

  Future<List<LeaveRequest>> getEmployeeleavesRequests(
      String company_id, String employee_id) async {
    final uri = Uri.parse("$_baseurl/get_specific_employee_requests");

    final data = jsonEncode({
      // Convert the map to a JSON string
      "employee_id": employee_id,
      "company_id": company_id,
    });
    log(data);

    try {
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          // Convert the map to a JSON string
          "employee_id": employee_id,
          "company_id": company_id,
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => LeaveRequest.fromJson(json)).toList();
      } else if (response.statusCode == 404) {
        log("no data");
        return [];
      } else {
        throw Exception('Failed to load leave requests');
      }
    } catch (e) {
      log(e.toString());
      return [];
    }
  }

  Future<List<LeaveRequest>> getAllLeavesRequests(
      String company_id, hr_id) async {
    final uri = Uri.parse("$_baseurl/get_all_requests");

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        // Convert the map to a JSON string
        "company_id": company_id,
        "hr_id": hr_id,
      }),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => LeaveRequest.fromJson(json)).toList();
    } else if (response.statusCode == 404) {
      log("no data");
      return [];
    } else {
      throw Exception('Failed to load leave requests');
    }
  }

  Future<dynamic> approveRejectLeave(
      {required String leave_id,
      required String leave_status,
      required String hr_id}) async {
    final data = jsonEncode({
      "leave_id": leave_id,
      "leave_status": leave_status,
      "hr_id": hr_id,
    });

    log(data);

    final uri = Uri.parse("$_baseurl/approve_or_reject_leave");

    final response = await http.post(uri,
        headers: {'Content-Type': 'application/json'}, body: data);

    if (response.statusCode == 200) {
      return true;
    } else if (response.statusCode == 400) {
      return "Invalid leave status";
    } else {
      return "something went wrong";
    }
  }
}
