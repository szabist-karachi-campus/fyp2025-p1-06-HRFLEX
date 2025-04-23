import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:developer';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hrflex/models/location.dart';
import 'package:hrflex/models/viewAttendance.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

class AttendanceRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> getlocations(String company_id) async {
    var uri = Uri.parse("$_baseurl/all_locations/$company_id");

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = response.body;

      Map<String, dynamic> jsonData = json.decode(data);

      // Parse the list
      List<Location> loadedLocations = (jsonData['locations'] as List)
          .map((locationJson) => Location.fromJson(locationJson))
          .toList();

      return [loadedLocations, true];
    } else if (response.statusCode == 404) {
      return ['User not found'];
    } else {
      return ["Something went wrong", false];
    }
  }

  Future<dynamic> startAttendance(
      String company_id, String shift_id, DateTime starting_date) async {
    var uri = Uri.parse("$_baseurl/start_attendance");
    try {
      final response = await http.post(
        uri,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "company_id": company_id,
          "shift_id": shift_id,
          "starting_date": starting_date.toIso8601String()
        }),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        log(response.body);
        return false;
      }
    } catch (e) {
      log(e.toString());
    }
  }

  Future<dynamic> isAttendanceStarted(
      String company_id, String shift_id) async {
    var uri = Uri.parse("$_baseurl/AttendanceisOpen");

    try {
      final response = await http.post(
        uri,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(
          {
            "companyId": company_id,
            "shiftId": shift_id,
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data['IsOpen'];
      }
    } catch (e) {
      log(e.toString());
    }
  }

  Future<dynamic> clockIn(
      String employeeId,
      String companyId,
      String locationId,
      String shiftId,
      String latitude,
      String longitude,
      String checkInTime) async {
    var uri = Uri.parse("$_baseurl/clockIn");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "employeeId": employeeId,
        "companyId": companyId,
        "locationId": locationId,
        "shiftId": shiftId,
        "latitude": latitude,
        "longitude": longitude,
        "checkInTime": checkInTime
      }),
    );

    log(
      jsonEncode({
        "employeeId": employeeId,
        "companyId": companyId,
        "locationId": locationId,
        "shiftId": shiftId,
        "latitude": latitude,
        "longitude": longitude,
        "checkInTime": checkInTime
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final attendance = data['attendance'];

      return [true, attendance];
    } else if (response.statusCode == 403) {
      return [false, "You are out of range"];
    } else {
      return [false, "Something went wrong"];
    }
  }

  Future<dynamic> clockOut(String employeeId, String checkOutTime) async {
    final url = Uri.parse('$_baseurl/clockOut');

    log(url.toString());

    try {
      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'employeeId': employeeId,
              'checkOutTime': checkOutTime,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return true;
      } else if (response.statusCode == 404) {
        return "Attendance not found";
      } else {
        log('Error: ${response.body}');
        return "Something went wrong!";
      }
    } on TimeoutException catch (_) {
      return "Request Timeout";
    } catch (e) {
      log('Server error: $e');
      return "Server Error";
    }
  }

  Future<dynamic> break_start(String employeeId, String breakstartTime) async {
    final url = Uri.parse('$_baseurl/breakIn');
    try {
      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'employeeId': employeeId,
              'breakInTime': breakstartTime,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 404) {
        return "Attendance not found";
      } else {
        return "Something went wrong";
      }
    } catch (e) {
      log("Error: $e");
    }
  }

  Future<dynamic> break_end(String employeeId, String breakEndTime) async {
    final url = Uri.parse('$_baseurl/breakOut');

    final send = jsonEncode({
      'employeeId': employeeId,
      'breakInTime': breakEndTime,
    });

    log(send.toString());
    try {
      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'employeeId': employeeId,
              'breakOutTime': breakEndTime,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final attendance = data['attendance'];

        final totalbreakTime = attendance['totalBreakTime'];
        log(totalbreakTime);
        return [true, totalbreakTime];
      } else if (response.statusCode == 404) {
        return ["Attendance not found"];
      } else if (response.statusCode == 400) {
        return ["No active break-in found!"];
      } else {
        return ["Something went wrong"];
      }
    } catch (e) {
      log("Error: $e");
    }
  }

  Future<dynamic> getAttendanceRecord(String employee_id) async {
    var uri = Uri.parse("$_baseurl/getAttendaceRecord/$employee_id");

    final response = await http.get(uri);

    try {
      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final data = res['data'];

        return data;
      } else if (response.statusCode == 404) {
        return 404;
      }
    } catch (e) {
      log("error: $e");
    }
  }

  Future<dynamic> getAllAttendanceRecord(String shift_id) async {
    final uri = Uri.parse("$_baseurl/getAllAttendanceRecord/$shift_id");

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final data = res['data'];
        return [200, data];
      } else {
        return ["No data Found!"];
      }
    } catch (e) {
      log(e.toString());
      return "Server Error";
    }
  }

  Future<dynamic> getAllRecordByDate(String shiftId, String date) async {
    final uri = Uri.parse("$_baseurl/getAllRecordByDate");
    final response = await http.post(uri,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "shiftId": shiftId,
          "date": date,
        }));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);

      // Map each record to the AttendanceRecord model
      List<ViewAttendance> records =
          data.map((json) => ViewAttendance.fromJson(json)).toList();

      return [true, records];
    } else {
      print("Failed to load attendance records");
      return ['Something went'];
    }
  }

  Future<void> downloadAndOpenAttendancePDF({
    required String companyId,
    required String date,
  }) async {
    final url = Uri.parse('$_baseurl/attendance/daily-report');

    log(
      jsonEncode({
        'companyId': companyId,
        'date': date,
      }),
    );

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'companyId': companyId,
        'date': date,
      }),
    );

    if (response.statusCode == 200) {
      final bytes = response.bodyBytes;

      // Save PDF to temporary directory
      final dir = await getTemporaryDirectory();
      final filePath = '${dir.path}/${date}_attendance_record.pdf';
      final file = File(filePath);
      await file.writeAsBytes(bytes);

      // Open the PDF file
      await OpenFile.open(filePath);
    } else {
      throw Exception('Failed to download PDF: ${response.statusCode}');
    }
  }
}
