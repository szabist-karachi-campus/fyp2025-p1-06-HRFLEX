class EmployeeAttendance {
  final String id;
  final String companyId;
  final String companyName;
  final String shiftId;
  final String shiftName;
  final DateTime? startedAt;
  final bool isOpen;
  final List<String> employees;

  EmployeeAttendance({
    required this.id,
    required this.companyId,
    required this.companyName,
    required this.shiftId,
    required this.shiftName,
    this.startedAt,
    this.isOpen = true,
    required this.employees,
  });

  factory EmployeeAttendance.fromJson(Map<String, dynamic> json) {
    return EmployeeAttendance(
      id: json['_id'] ?? '',
      companyId: json['company_id'] ?? '',
      companyName: json['company_name'] ?? '',
      shiftId: json['shift_id'] ?? '',
      shiftName: json['shift_name'] ?? '',
      startedAt: json['startedAt'] != null ? DateTime.parse(json['startedAt']) : null,
      isOpen: json['isOpen'] ?? true,
      employees: List<String>.from(json['employees'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'company_id': companyId,
      'company_name': companyName,
      'shift_id': shiftId,
      'shift_name': shiftName,
      'startedAt': startedAt?.toIso8601String(),
      'isOpen': isOpen,
      'employees': employees,
    };
  }
}
