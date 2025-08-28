import 'package:hrflex/models/companyInfo.dart';
import 'package:hrflex/models/location.dart';

class CompanyInitalData {
  String companyId;
  CompanyInfo companyInfo;
  List<Location> locations;

  CompanyInitalData({
    required this.companyId,
    required this.companyInfo,
    required this.locations,
  });

  // From JSON
  factory CompanyInitalData.fromJson(Map<String, dynamic> json) {
    return CompanyInitalData(
      companyId: json['company_id'] as String,
      companyInfo: CompanyInfo.fromJson(json['company_info']),
      locations: (json['locations'] as List<dynamic>)
          .map((e) => Location.fromJson(e))
          .toList(),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'company_id': companyId,
      'company_info': companyInfo.toJson(),
      'locations': locations.map((e) => e.toJson()).toList(),
    };
  }
}