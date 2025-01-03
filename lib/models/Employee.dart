class Empoloyee {
  Empoloyee({
    required this.id,
    required this.employeeName,
    required this.email,
    required this.gender,
    required this.joinedAt,
    required this.designation,
    required this.department,
    required this.company,
    required this.company_id,
    required this.role,
  });
  late final String id;
  late final String employeeName;
  late final String email;
  late final String gender;
  late final String joinedAt;
  late final String designation;
  late final String department;
  late final String company;
  late final String company_id;
  late final String role;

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
    return _data;
  }
}
