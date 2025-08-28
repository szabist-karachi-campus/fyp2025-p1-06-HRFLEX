class Companystats {
  final int employee;
  final int leaves;
  final int totalBreak;
  final int totalPresent;

  Companystats({
    required this.employee,
    required this.leaves,
    required this.totalBreak,
    required this.totalPresent,
  });

  factory Companystats.fromJson(Map<String, dynamic> json) {
    return Companystats(
      employee: json['employee'] ?? 0,
      leaves: json['leaves'] ?? 0,
      totalBreak: json['totalBreak'] ?? 0,
      totalPresent: json['totalPresent'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employee': employee,
      'leaves': leaves,
      'totalBreak': totalBreak,
      'totalPresent': totalPresent,
    };
  }
}
