class AttendanceRecord {
  final String companyId;
  final String locationId;
  final String shiftId;
  final String employeeId;
  final DateTime date;
  final String? checkIn;
  final String? breakIn;
  final String? breakOut;
  final String? checkOut;

  AttendanceRecord({
    required this.companyId,
    required this.locationId,
    required this.shiftId,
    required this.employeeId,
    required this.date,
    this.checkIn,
    this.breakIn,
    this.breakOut,
    this.checkOut,
  });

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      companyId: json['companyId'],
      locationId: json['locationId'],
      shiftId: json['shiftId'],
      employeeId: json['employeeId'],
      date: DateTime.parse(json['date']),
      checkIn: json['checkIn'],
      breakIn: json['breakIn'],
      breakOut: json['breakOut'],
      checkOut: json['checkOut'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'companyId': companyId,
      'locationId': locationId,
      'shiftId': shiftId,
      'employeeId': employeeId,
      'date': date.toIso8601String(),
      'checkIn': checkIn,
      'breakIn': breakIn,
      'breakOut': breakOut,
      'checkOut': checkOut,
    };
  }
}
