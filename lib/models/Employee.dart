class Empoloyee {
  Empoloyee({
    this.id,
    required this.employeeName,
    required this.email,
    required this.gender,
    required this.joinedAt,
    required this.designation,
    required this.department,
    required this.company,
    required this.company_id,
    required this.role,
    required this.assignedLocationName,
    required this.assignedLocationId,
    required this.coordinates,
    required this.assignedShiftName,
    required this.assignedShiftId,
    this.playerId,
  });
  String? id;
  late final String employeeName;
  late final String email;
  late final String gender;
  late final String joinedAt;
  late final String designation;
  late final String department;
  late final String company;
  late final String company_id;
  late final String role;
  late final String assignedLocationName;
  late final String assignedLocationId;
  late final Coordinates coordinates;
  late final String assignedShiftName;
  late final String assignedShiftId;
  String? playerId;

  Empoloyee.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    employeeName = json['employeeName'];
    email = json['email'];
    gender = json['gender'];
    joinedAt = json['joinedAt'];
    designation = json['designation'];
    department = json['department'];
    company = json['company'];
    company_id = json['company_id'];
    role = json['role'];
    assignedLocationName = json['assigned_location_name'];
    assignedLocationId = json['assigned_location_id'];
    coordinates = Coordinates.fromJson(json['coordinates']);
    assignedShiftName = json['assigned_shift_name'];
    assignedShiftId = json['assigned_shift_id'];
    playerId = json['playerId'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['_id'] = id;
    _data['employeeName'] = employeeName;
    _data['email'] = email;
    _data['gender'] = gender;
    _data['joinedAt'] = joinedAt;
    _data['designation'] = designation;
    _data['department'] = department;
    _data['company'] = company;
    _data['company_id'] = company_id;
    _data['role'] = role;
    _data['assigned_location_name'] = assignedLocationName;
    _data['assigned_location_id'] = assignedLocationId;
    _data['coordinates'] = coordinates.toJson();
    _data['assigned_shift_name'] = assignedShiftName;
    _data['assigned_shift_id'] = assignedShiftId;
    _data['playerId'] = playerId;
    return _data;
  }
}

class Coordinates {
  Coordinates({
    required this.longitude,
    required this.latitude,
  });

  late final double longitude;
  late final double latitude;

  Coordinates.fromJson(Map<String, dynamic> json) {
    longitude = json['longitude'].toDouble();
    latitude = json['latitude'].toDouble();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['longitude'] = longitude;
    _data['latitude'] = latitude;
    return _data;
  }
}
