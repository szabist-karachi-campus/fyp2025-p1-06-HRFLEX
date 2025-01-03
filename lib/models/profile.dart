class Profile {
  final String? jobTitle;
  final String? jobDescription;
  final String? joining_date;

  Profile(
      {required this.jobTitle,
      required this.jobDescription,
      this.joining_date});

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
        jobTitle: json['job_title'],
        jobDescription: json['job_description'],
        joining_date: json['joining_date']);
  }

  Map<String, dynamic> toJson() {
    return {
      'job_title': jobTitle,
      'job_description': jobDescription,
      'joining_date': joining_date,
    };
  }
}
