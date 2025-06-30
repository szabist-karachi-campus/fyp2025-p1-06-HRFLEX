// Overview Model
class Overview {
  final String employee_id;
  final String? name;
  final String? phoneNo;
  final String? email;
  final String? birthday;
  final String? gender;
  final String? address;
  final List<String>? skills;

  Overview({
    required this.employee_id,
    required this.name,
    required this.phoneNo,
    required this.email,
    required this.birthday,
    required this.gender,
    required this.address,
    required this.skills,
  });

  factory Overview.fromJson(Map<String, dynamic> json) {
    return Overview(
      employee_id: json['employee_id'],
      name: json['name'],
      phoneNo: json['phone_no'],
      email: json['email'],
      birthday: json['birthday'],
      gender: json['gender'],
      address: json['address'],
      skills: List<String>.from(json['skills']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employee_id': employee_id,
      'name': name,
      'phone_no': phoneNo,
      'email': email,
      'birthday': birthday,
      'gender': gender,
      'address': address,
      'skills': skills,
    };
  }
}
