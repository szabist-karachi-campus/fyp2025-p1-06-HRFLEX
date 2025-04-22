class Profile {
  final String? jobTitle;
  final String? jobDescription;
  final String? joining_date;
  final String? profile_image;

  Profile(
      {required this.jobTitle,
      required this.jobDescription,
      this.joining_date,
      this.profile_image});

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
        jobTitle: json['job_title'],
        jobDescription: json['job_description'],
        joining_date: json['joining_date'],
        profile_image: json['profile_image']);
  }

  Object? get id => null;

  Map<String, dynamic> toJson() {
    return {
      'job_title': jobTitle,
      'job_description': jobDescription,
      'joining_date': joining_date,
      'profile_image': profile_image
    };
  }
}
