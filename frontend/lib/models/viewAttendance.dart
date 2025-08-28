import 'package:hrflex/models/Employee.dart';

class ViewAttendance {
  final String companyId;
  final String locationId;
  final String shiftId;
  final Empoloyee employeeId; // Employee model added here
  final DateTime date;
  final String? checkIn;
  final String? checkOut;
  final String status;
  final String totalHoursWorked;
  final List<Break> breaks;
  final String totalBreakTime;
  final String
      profileImage; // Profile image added directly to the attendance record

  ViewAttendance({
    required this.companyId,
    required this.locationId,
    required this.shiftId,
    required this.employeeId, // Employee object in the constructor
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.status,
    required this.totalHoursWorked,
    required this.breaks,
    required this.totalBreakTime,
    required this.profileImage, // Constructor includes profileImage
  });

  factory ViewAttendance.fromJson(Map<String, dynamic> json) {
    var breakList = json['breaks'] as List? ?? [];
    List<Break> breaks = breakList.map((item) => Break.fromJson(item)).toList();

    // Mapping employeeId as an Employee model
    Empoloyee employee = Empoloyee.fromJson(json['employeeId']);

    return ViewAttendance(
      companyId: json['companyId'],
      locationId: json['locationId'],
      shiftId: json['shiftId'],
      employeeId: employee, // Use the Employee model here
      date: DateTime.parse(json['date']),
      checkIn: json['checkIn'],
      checkOut: json['checkOut'],
      status: json['status'],
      totalHoursWorked: json['totalHoursWorked'] ?? '',
      breaks: breaks,
      totalBreakTime: json['totalBreakTime'],
      profileImage: json['profileImage'] ??
          '', // Access profileImage directly from the response
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'companyId': companyId,
      'locationId': locationId,
      'shiftId': shiftId,
      'employeeId': employeeId.toJson(), // Convert employee object to JSON
      'date': date.toIso8601String(),
      'checkIn': checkIn,
      'checkOut': checkOut,
      'status': status,
      'totalHoursWorked': totalHoursWorked,
      'breaks': breaks.map((e) => e.toJson()).toList(),
      'totalBreakTime': totalBreakTime,
      'profileImage': profileImage,
    };
  }
}

class Break {
  final String breakIn;
  final String breakOut;

  Break({
    required this.breakIn,
    required this.breakOut,
  });

  factory Break.fromJson(Map<String, dynamic> json) {
    return Break(
      breakIn: json['breakIn'] ?? "",
      breakOut: json['breakOut'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'breakIn': breakIn,
      'breakOut': breakOut,
    };
  }
}
