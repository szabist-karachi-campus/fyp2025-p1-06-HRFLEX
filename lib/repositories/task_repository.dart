import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:hrflex/models/task.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class TaskRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> createTask({
    required String companyId,
    required String createdById,
    required String createdByType,
    required List<String> assignedEmpIds,
    required String projectName,
    required String taskTitle,
    required String taskDescription,
    required String priority,
  }) async {
    final url = Uri.parse('$_baseurl/add_task');

    final Map<String, dynamic> payload = {
      "companyId": companyId,
      "createdById": createdById,
      "createdByType": createdByType,
      "assignedEmpsId": assignedEmpIds,
      "projectName": projectName,
      "taskTitle": taskTitle,
      "taskDescription": taskDescription,
      "priority": priority,
    };

    log(jsonEncode(payload));

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 400) {
        return "Values are Incomplete";
      } else if (response.statusCode == 404) {
        return "User Not Found";
      } else {
        return "Somthing went Wrong";
      }
    } catch (e) {
      print("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> editTask({
    required String taskId,
    required List<String> assignedEmployeesId,
    required String projectName,
    required String taskTitle,
    required String taskDescription,
    required String priority,
    required int progressPercentage,
  }) async {
    final url = Uri.parse('$_baseurl/edit_task/$taskId');

    if (taskId.isEmpty) {
      return ["Something went wrong, try again"];
    }
    log(taskId);
    log(jsonEncode({
      'assignedEmployeesId': assignedEmployeesId,
      'projectName': projectName,
      'taskTitle': taskTitle,
      'taskDescription': taskDescription,
      'priority': priority,
      'progressPercentage': progressPercentage,
    }));

    try {
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'assignedEmployeesId': assignedEmployeesId,
          'projectName': projectName,
          'taskTitle': taskTitle,
          'taskDescription': taskDescription,
          'priority': priority,
          'progressPercentage': progressPercentage,
        }),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);

        log(body.toString());

        return true;
      } else if (response.statusCode == 404) {
        return "Task not found!";
      } else if (response.statusCode == 400) {
        return "Invalid data provided";
      } else {
        return "Server error, please try again";
      }
    } catch (e) {
      log("Edit Task Error: $e");
      return "An unexpected error occurred";
    }
  }

  Future<dynamic> viewAllTask(String id) async {
    final url = Uri.parse('$_baseurl/get_all_tasks/$id');

    if (id == "") {
      return ["Something went Wrong \n Try login again"];
    }

    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final List<dynamic> data = body["data"];
        List<Task> tasks = data.map((json) => Task.fromJson(json)).toList();
        log("success");
        log(tasks.length.toString());
        return [true, tasks];
      } else if (response.statusCode == 400) {
        return ["Data is Incomplete"];
      } else {
        return ["Server Error"];
      }
    } catch (e) {
      log("error $e");
    }
  }

  Future<dynamic> getEmpTask(String id, String compId) async {
    final url = Uri.parse('$_baseurl/get_all_emp_tasks/$id/$compId');

    if (id == "" || compId == "") {
      return ["Something went wrong log in again"];
    }

    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final List<dynamic> data = body["data"];
        List<Task> tasks = data.map((json) => Task.fromJson(json)).toList();
        return [true, tasks];
      } else if (response.statusCode == 400) {
        return ["Data is Incomplete"];
      } else if (response.statusCode == 404) {
        return ["User Not Found!"];
      } else {
        return ["Server Error"];
      }
    } catch (e) {
      log("error $e");
    }
  }

  Future<dynamic> deleteTask(String taskId) async {
    final url = Uri.parse('$_baseurl/delete_task/$taskId');

    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 400) {
        return "Task not Found";
      } else if (response.statusCode == 404) {
        return "User Not Found!";
      } else {
        return "Server Error";
      }
    } catch (e) {
      log("error $e");
    }
  }
}
