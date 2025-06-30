import 'dart:convert';
import 'dart:developer';

import 'package:hrflex/models/tick.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class TickingRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<dynamic> createTicket(String title, String description,
      String category, String priority, String companyId, String id) async {
    try {
      final url = Uri.parse('$_baseurl/createTicket/$id');

      final payload = jsonEncode({
        "title": title,
        "description": description,
        "category": category,
        "priority": priority,
        "companyId": companyId
      });

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: payload,
      );

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final ticket = res['ticket'];
        return [true, Ticket.fromJson(ticket)];
      } else if (response.statusCode == 400) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [message];
      } else {
        return ["Something went Wrong"];
      }
    } catch (e) {
      log("Error $e");
      return ["Server Error"];
    }
  }

  Future<dynamic> getTicketById(String id) async {
    try {
      final url = Uri.parse('$_baseurl/getTicketById/$id');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final ticket = res['ticket'];
        return [success, ticket];
      } else if (response.statusCode == 404) {
        return ["Ticket not found!"];
      } else {
        return ["Something went Wrong!"];
      }
    } catch (e) {
      log("Error $e");
      return ["Server Error"];
    }
  }

  Future<dynamic> updateTicket(
      String ticketId, String employeeid, Ticket ticket) async {
    try {
      final url = Uri.parse('$_baseurl/updateTicket/$ticketId/$employeeid');

      final response = await http.put(
        url,
        body: ticket.toJson(),
      );

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final ticket = res['ticket'];
        return [success, ticket];
      } else if (response.statusCode == 404) {
        return ["Ticket not found!"];
      } else if (response.statusCode == 403) {
        return ['You are not authorized to update this ticket'];
      } else {
        return ["Something went wrong"];
      }
    } catch (e) {
      log("Error $e");
      return ["Server Error"];
    }
  }

  Future<dynamic> deleteTicket(
      String ticketId, String employeeId, String companyId) async {
    try {
      final url =
          Uri.parse('$_baseurl/addendpoint/$ticketId/$employeeId/$companyId');

      final response = await http.delete(url);

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 400 ||
          response.statusCode == 404 ||
          response.statusCode == 404) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return message;
      } else {
        return "Something went wrong!";
      }
    } catch (e) {
      log("Error $e");
      return "Server Error";
    }
  }

  Future<dynamic> updateTicketStatus(
      String ticketId, String employeeid, String status) async {
    try {
      final url =
          Uri.parse('$_baseurl/updateTicketStatus/$ticketId/$employeeid');

      final payload = jsonEncode({"status": status});
      final response = await http.put(
        url,
        body: payload,
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final ticket = res['ticket'];

        return [success, ticket];
      } else if (response.statusCode == 404 || response.statusCode == 403) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [message];
      } else {}
    } catch (e) {
      log("Error $e");
      return ["Server Error"];
    }
  }

  Future<dynamic> repoenTicket(String ticketId, String employeeId) async {
    try {
      final url = Uri.parse('$_baseurl/repoenTicket/$ticketId/$employeeId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final ticket = res['ticket'];
        return [success, ticket];
      } else if (response.statusCode == 403 || response.statusCode == 404) {
        final res = jsonDecode(response.body);
        final message = res['message'];
        return [message];
      } else {
        return ["Something went wrong!"];
      }
    } catch (e) {
      log("Error $e");
      return "Server Error";
    }
  }

  Future<dynamic> getTicketByEmployee(String employeeId) async {
    try {
      final url = Uri.parse('$_baseurl/getTicketByEmployee/$employeeId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final tickets = res['tickets'];
        return [success, tickets];
      } else if (response.statusCode == 400) {
        return ["Employee not found"];
      } else {
        return ["Something went wrong!"];
      }
    } catch (e) {
      log("Error $e");
      return ["Server Error"];
    }
  }

  Future<dynamic> getAssignedTickets(String employeeId) async {
    try {
      final url = Uri.parse('$_baseurl/getAssignedTickets/$employeeId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        // final success = res['success'];
        final tickets = res['tickets'];
        return [true, tickets];
      } else if (response.statusCode == 400) {
        return ["Employee not found"];
      } else {
        return ["Something went wrong!"];
      }
    } catch (e) {
      log("Error $e");
      return "Server Error";
    }
  }

  Future<dynamic> getTicketsByStatus(String status, companyId) async {
    try {
      final url = Uri.parse('$_baseurl/getTicketsByStatus/$status/$companyId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final tickets = res['tickets'];
        return [success, tickets];
      } else if (response.statusCode == 400) {
        return ["Invalid status"];
      } else {
        return ["Something went wrong!"];
      }
    } catch (e) {
      log("Error $e");
      return "Server Error";
    }
  }

  Future<dynamic> getTicketsByCategory(String category, companyId) async {
    try {
      final url =
          Uri.parse('$_baseurl/getTicketsByCategory/$category/$companyId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final tickets = res['tickets'];
        return [success, tickets];
      } else if (response.statusCode == 400) {
        return ["Company not found!"];
      } else {
        return ["Something went wrong!"];
      }
    } catch (e) {
      log("Error $e");
      return "Server Error";
    }
  }

  Future<dynamic> getResolvedTickets(String employeeId, companyId) async {
    try {
      final url =
          Uri.parse('$_baseurl/getResolvedTickets/$employeeId/$companyId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final tickets = res['tickets'];
        return [success, tickets];
      } else if (response.statusCode == 400) {
        return ["employee not found!"];
      } else {
        return ["Something went wrong!"];
      }
    } catch (e) {
      log("Error $e");
      return "Server Error";
    }
  }

  Future<dynamic> getOpenTickets(String employeeId, companyId) async {
    try {
      final url = Uri.parse('$_baseurl/getOpenTickets/$employeeId/$companyId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final tickets = res['tickets'];
        return [success, tickets];
      } else if (response.statusCode == 400) {
        return ["employee not found!"];
      } else {
        return ["Something went wrong!"];
      }
    } catch (e) {
      log("Error $e");
      return "Server Error";
    }
  }

  Future<dynamic> getTicketsByCreatorAndCompany(
      String creatorId, String companyId) async {
    try {
      final url = Uri.parse(
          '$_baseurl/getTicketsByCreatorAndCompany/$creatorId/$companyId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final tickets = res['tickets'];
        return [success, tickets];
      } else if (response.statusCode == 404) {
        return ["Ticket creator not found!"];
      } else {
        return ["Something went wrong!"];
      }
    } catch (e) {
      log("Error fetching tickets: $e");
      return ["Server Error"];
    }
  }

  Future<dynamic> getAllTicketsByCompany(String companyId) async {
    if (companyId == "") return ['Something went wrong!'];
    try {
      final url = Uri.parse('$_baseurl/getTicketsByCompany/$companyId');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final res = jsonDecode(response.body);
        final success = res['success'];
        final tickets = res['tickets'];
        return [success, tickets];
      } else if (response.statusCode == 400) {
        return ["Invalid company ID"];
      } else if (response.statusCode == 404) {
        return ["No tickets found"];
      } else {
        return ["Something went wrong"];
      }
    } catch (e) {
      log("Error fetching tickets by company: $e");
      return ["Server Error"];
    }
  }
}
