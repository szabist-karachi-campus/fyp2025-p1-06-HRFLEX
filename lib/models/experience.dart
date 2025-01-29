import 'dart:developer';

import 'package:hrflex/models/education.dart';
import 'package:hrflex/models/work_experience.dart';

class Experience {
  final List<WorkExperience> workExperience;
  final List<Education> education;

  Experience({
    required this.workExperience,
    required this.education,
  });

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      workExperience: (json['work_experience'] as List)
          .map((item) => WorkExperience.fromJson(item))
          .toList(),
      education: (json['education'] as List)
          .map((item) => Education.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'work_experience': workExperience.map((e) => e.toJson()).toList(),
      'education': education.map((e) => e.toJson()).toList(),
    };
  }
}
