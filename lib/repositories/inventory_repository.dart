import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:hrflex/models/inventory.dart';
import 'package:hrflex/models/inventory_logs.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class InventoryRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> uploadImage(String userId, File file) async {
    try {
      final uri = Uri.parse('$_baseurl/getImageUrl');
      final request = http.MultipartRequest('GET', uri);

      // Adding the userId field
      request.fields['userId'] = userId;

      request.files.add(await http.MultipartFile.fromPath('image', file.path));

      final response = await request.send();

      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        final res = json.decode(responseBody);
        final bool success = res['success'];
        final url = res['url'];
        return [success, url];
      } else if (response.statusCode == 400) {
        return [false, "Image not Uploded"];
      } else {
        return [false, "Image can not be uploaded"];
      }
    } catch (e) {
      log("Error: $e");
      return [false, "Server Error"];
    }
  }

  Future<dynamic> createInventory(Inventory inventory) async {
    try {
      final url = Uri.parse('$_baseurl/createInventory');

      final response = await http.post(url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(inventory.toJson()));

      log(jsonEncode(inventory.toJson()));

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final inventory = res['inventory'];
        return [true, inventory];
      } else if (response.statusCode == 400) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [false, message];
      } else {
        log("[Inventory Repo Error ] ${response.statusCode} ${response.body}");
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> deleteInventory(String id) async {
    try {
      final url = Uri.parse('$_baseurl/deleteInventory/$id');

      final response = await http.delete(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [true, message];
      } else if (response.statusCode == 404) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [false, message];
      } else {
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> getAllInventory(String companyId) async {
    if (companyId == "") {
      return [false, "Company ID not found"];
    }
    try {
      final url = Uri.parse('$_baseurl/getAllInventory/$companyId');

      log(url.toString());

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final List<dynamic> data = res['data'];
        List<Inventory> inventories =
            data.map((json) => Inventory.fromJson(json)).toList();
        return [true, inventories];
      } else if (response.statusCode == 400) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [false, message];
      } else {
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> getInventoryById(String id) async {
    try {
      final url = Uri.parse('$_baseurl/getInventoryById/$id');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final data = res['data'];
        return [true, data];
      } else if (response.statusCode == 404) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [false, message];
      } else {
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> updateInventoryItem(
      String Empid, String itemId, Inventory inventory) async {
    try {
      final url = Uri.parse('$_baseurl/updateInventoryItem/$Empid/$itemId');
      log(url.toString());
      // log(inventory.toJson());

      final response = await http.put(url, body: inventory.toJson());

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final data = res['data'];
        return [true, data];
      } else if (response.statusCode == 404 || response.statusCode == 403) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [false, message];
      } else {
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> assignInventory(
      String id, String employeeId, String companyId) async {
    if (id == "" || employeeId == "" || companyId == "") {
      return [false, "Something went worng"];
    }
    try {
      final url = Uri.parse('$_baseurl/assignInventory/$id');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "employeeId": employeeId,
          "companyId": companyId,
        }),
      );

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final data = res['data'];
        return [true, data];
      } else if (response.statusCode == 404 || response.statusCode == 400) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [false, message];
      } else {
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> returnInventory(
      String id, String employeeId, String companyId) async {
    try {
      final url = Uri.parse('$_baseurl/returnInventory/$id');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "employeeId": employeeId,
          "companyId": companyId,
        }),
      );

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final data = res['data'];
        return [true, data];
      } else if (response.statusCode == 404 || response.statusCode == 400) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [false, message];
      } else {
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> updateInventoryStatus(
      String id, String status, String reason, String performedBy) async {
    try {
      final url = Uri.parse('$_baseurl/updateInventoryStatus/$id');

      final payload = jsonEncode(
          {"status": status, "reason": reason, "performedBy": performedBy});

      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: payload,
      );

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final data = res['data'];
        return [true, data];
      } else if (response.statusCode == 404 ||
          response.statusCode == 400 ||
          response.statusCode == 400) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [false, message];
      } else {
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error: $e");
      return "Server Error";
    }
  }

  Future<dynamic> getInventoryLogs(String inventoryId) async {
    try {
      final url = Uri.parse('$_baseurl/getInventoryItemLogs/$inventoryId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final List<dynamic> logs = res['logs'];

        final logModels =
            logs.map((logJson) => InventoryLogModel.fromJson(logJson)).toList();

        return [true, logModels];
      } else if (response.statusCode == 404 || response.statusCode == 400) {
        final res = jsonDecode(response.body);
        return [false, res['message']];
      } else {
        return [false, 'Something went wrong!'];
      }
    } catch (e) {
      log("Error fetching logs: $e");
      return [false, "Server Error"];
    }
  }

  Future<dynamic> getAssignedInventoriesByEmployee({
    required String employeeId,
    required String companyId,
  }) async {
    try {
      final url = Uri.parse(
          "$_baseurl/getInventoryAssignedToEmployee/$employeeId/$companyId");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final List<dynamic> data = res['data'];
        return [true, data];
      } else if (response.statusCode == 404 || response.statusCode == 400) {
        final res = jsonDecode(response.body);
        return [false, res['message']];
      } else {
        return [false, "Something went wrong!"];
      }
    } catch (e) {
      log("Error fetching assigned inventories: $e");
      return [false, "Server error"];
    }
  }
}
