class WorkExperience {
  final String title;
  final String company;
  final String jobType;
  final DateTime startingDate;
  final DateTime endingDate;
  final String jobLocation;

  WorkExperience({
    required this.title,
    required this.company,
    required this.jobType,
    required this.startingDate,
    required this.endingDate,
    required this.jobLocation,
  });

  factory WorkExperience.fromJson(Map<String, dynamic> json) {
    return WorkExperience(
      title: json['title'],
      company: json['company'] ,
      jobType: json['job_type'],
      startingDate: DateTime.parse(json['starting_date']),
      endingDate: DateTime.parse(json['ending_date']),
      jobLocation: json['job_location'] ,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'company': company,
      'job_type': jobType,
      'starting_date': startingDate.toIso8601String(),
      'ending_date': endingDate.toIso8601String(),
      'job_location': jobLocation,
    };
  }
}
