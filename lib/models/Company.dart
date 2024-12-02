class Company {
  Company({
    required this.Companyname,
    required this.email,
    this.password,
    this.isInitalSetup,
  });

  late final String Companyname;
  late final String email;
  late final String? password;
  late final bool? isInitalSetup;

  Company.fromJson(Map<String, dynamic> json) {
    Companyname = json['Companyname'];
    email = json['email'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['Companyname'] = Companyname;
    _data['email'] = email;
    _data['password'] = password;

    return _data;
  }
}
