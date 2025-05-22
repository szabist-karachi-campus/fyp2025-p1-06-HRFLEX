import 'dart:convert';
import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/inventory.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class InventoryRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> createInventory(Inventory inventory) async {
    try {
      final url = Uri.parse('$_baseurl/createInventory');

      final response = await http.post(url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            "ItemName": inventory.itemName,
            "category": inventory.category,
            "quantity": inventory.quantity,
            "purchaseDate": inventory.purchaseDate.toIso8601String(),
            "addedBy": inventory.addedBy,
            "companyId": inventory.companyId,
            "description": inventory.description,
          }));

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final inventory = res['inventory'];
        return [true, inventory];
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
    try {
      final url = Uri.parse('$_baseurl/getAllInventory/$companyId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final data = res['data'];
        return [true, data];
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

      final response = await http.post(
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
}
