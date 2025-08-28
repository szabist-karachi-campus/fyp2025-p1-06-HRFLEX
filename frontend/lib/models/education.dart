class Education {
  final String institute;
  final String degreeName;
  final DateTime startingDate;
  final DateTime endingDate;

  Education({
    required this.institute,
    required this.degreeName,
    required this.startingDate,
    required this.endingDate,
  });

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      institute: json['institute'],
      degreeName: json['degree_name'],
      startingDate: DateTime.parse(json['starting_date']),
      endingDate: DateTime.parse(json['ending_date']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'institute': institute,
      'degree_name': degreeName,
      'starting_date': startingDate.toIso8601String(),
      'ending_date': endingDate.toIso8601String(),
    };
  }
}
