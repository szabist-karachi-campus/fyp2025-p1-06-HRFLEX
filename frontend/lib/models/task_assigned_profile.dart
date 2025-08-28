class AssignedProfile {
  final String id;
  final Profile profile;
  final Overview overview;

  AssignedProfile({
    required this.id,
    required this.profile,
    required this.overview,
  });

  factory AssignedProfile.fromJson(Map<String, dynamic> json) {
    return AssignedProfile(
      id: json['_id'],
      profile: Profile.fromJson(json['profile']),
      overview: Overview.fromJson(json['overview']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'profile': profile.toJson(),
      'overview': overview.toJson(),
    };
  }
}

class Profile {
  final String profileImage;

  Profile({required this.profileImage});

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      profileImage: json['profile_image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile_image': profileImage,
    };
  }
}

class Overview {
  final String employeeId;
  final String name;

  Overview({
    required this.employeeId,
    required this.name,
  });

  factory Overview.fromJson(Map<String, dynamic> json) {
    return Overview(
      employeeId: json['employee_id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employee_id': employeeId,
      'name': name,
    };
  }
}
