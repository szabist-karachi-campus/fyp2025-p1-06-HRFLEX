class CompanyInfo {
  String companyName;
  String industry;
  DateTime startingDate;
  String registeredIn;

  CompanyInfo({
    required this.companyName,
    required this.industry,
    required this.startingDate,
    required this.registeredIn,
  });

  // From JSON
  factory CompanyInfo.fromJson(Map<String, dynamic> json) {
    return CompanyInfo(
      companyName: json['company_name'] as String,
      industry: json['industry'] as String,
      startingDate: DateTime.parse(json['starting_date']),
      registeredIn: json['registeredIn'] as String,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'company_name': companyName,
      'industry': industry,
      'starting_date': startingDate.toIso8601String(),
      'registeredIn': registeredIn,
    };
  }
}
