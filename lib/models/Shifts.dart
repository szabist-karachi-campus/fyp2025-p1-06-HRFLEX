// ignore: file_names
class Shift {
  String? id;
  String shiftTitle;
  DateTime startAt;
  DateTime endAt;
  DateTime breakStartAt;
  DateTime breakEndAt;
  String totalWorkingHours; // Already calculated
  String totalBreakTime;
  bool isStarted;

  Shift({
    this.id,
    required this.shiftTitle,
    required this.startAt,
    required this.endAt,
    required this.breakStartAt,
    required this.breakEndAt,
    required this.totalWorkingHours,
    required this.totalBreakTime,
    required this.isStarted,
  });

  // // From JSON
  // factory Shift.fromJson(Map<String, dynamic> json) {
  //   return Shift(
  //     shiftTitle: json['shift_title'] as String,
  //     startAt: _timeOfDayFromString(json['start_at']),
  //     endAt: _timeOfDayFromString(json['end_at']),
  //     breakStartAt: _timeOfDayFromString(json['break_start_at']),
  //     breakEndAt: _timeOfDayFromString(json['break_end_at']),
  //     totalWorkingHours: json['total_working_hours'] as String,
  //     totalBreakTime: json['total_break_time'] as String,
  //   );
  // }

  // From JSON
  factory Shift.fromJson(Map<String, dynamic> json) {
    return Shift(
      id: json['_id'] ?? "",
      shiftTitle: json['shift_title'] as String,
      startAt: DateTime.parse(json['start_at']),
      endAt: DateTime.parse(json['end_at']),
      breakStartAt: DateTime.parse(json['break_start_at']),
      breakEndAt: DateTime.parse(json['break_end_at']),
      totalWorkingHours: json['total_working_hours'] as String,
      totalBreakTime: json['total_break_time'] as String,
      isStarted: json['isStarted'] ?? false,
    );
  }

  // // To JSON
  // Map<String, dynamic> toJson() {
  //   return {
  //     'shift_title': shiftTitle,
  //     'start_at': _timeOfDayToString(startAt),
  //     'end_at': _timeOfDayToString(endAt),
  //     'break_start_at': _timeOfDayToString(breakStartAt),
  //     'break_end_at': _timeOfDayToString(breakEndAt),
  //     'total_working_hours': totalWorkingHours,
  //     'total_break_time': totalBreakTime,
  //   };
  // }
  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'shift_title': shiftTitle,
      'start_at': startAt.toIso8601String(),
      'end_at': endAt.toIso8601String(),
      'break_start_at': breakStartAt.toIso8601String(),
      'break_end_at': breakEndAt.toIso8601String(),
      'total_working_hours': totalWorkingHours,
      'total_break_time': totalBreakTime,
      'isStarted': isStarted,
    };
  }

  // Helper: Convert TimeOfDay to String
  static String _timeOfDayToString(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  // // Helper: Convert String to TimeOfDay
  // static DateTime _timeOfDayFromString(String timeString) {
  //   final parts = timeString.split(':');
  //   return DateTime(
  //     1970,1,
  //     hour: int.parse(parts[0]),
  //     minute: int.parse(parts[1]),
  //   );
  // }
}
