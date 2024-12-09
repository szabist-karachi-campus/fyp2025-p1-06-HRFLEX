class Company {
  Company({
    required this.id,
    required this.Companyname,
    required this.email,
    this.password,
    this.isInitalSetup,
  });
  late final String id;
  late final String Companyname;
  late final String email;
  late final String? password;
  late final bool? isInitalSetup;

  Company.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    Companyname = json['Companyname'];
    email = json['email'];
    password = json['password'];
    isInitalSetup = json['isInitalSetup'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['Companyname'] = Companyname;
    _data['email'] = email;
    _data['password'] = password;
    _data['isInitalSetup'] = isInitalSetup;

    return _data;
  }
}
