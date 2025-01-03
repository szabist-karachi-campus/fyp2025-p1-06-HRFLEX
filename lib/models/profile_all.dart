import 'package:hrflex/models/experience.dart';
import 'package:hrflex/models/overview.dart';
import 'package:hrflex/models/profile.dart';

class ProfileAll {
  final Profile profile;
  final Overview overview;
  final Experience experience;

  ProfileAll({
    required this.profile,
    required this.overview,
    required this.experience,
  });

  factory ProfileAll.fromJson(Map<String, dynamic> json) {
    return ProfileAll(
      profile: Profile.fromJson(json['profile']),
      overview: Overview.fromJson(json['overview']),
      experience: Experience.fromJson(json['experience']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile': profile.toJson(),
      'overview': overview.toJson(),
      'experience': experience.toJson(),
    };
  }
}
