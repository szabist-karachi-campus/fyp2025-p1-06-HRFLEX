import 'package:hrflex/models/location.dart';

class CompanyProfile {
  final String companyId;
  final String companyName;
  final String companyImgUrl;
  final String companySlogan;
  final String companyCreatedAt;
  final String companyOverview;
  final String companyWebsite;
  final String companyPhone;
  final String email;
  final String company_industry;
  final String companySizeMin;
  final String companySizeMax;
  final String headQuarters;
  final String companyLinkedinLink;
  final String companyGithubLink;
  final String companyFacebookLink;
  final String companyTwitterLink;
  final String companyInstagramLink;
  final List<Location> companyLocation;

  CompanyProfile({
    required this.companyId,
    required this.companyName,
    required this.companyImgUrl,
    required this.companySlogan,
    required this.companyCreatedAt,
    required this.companyOverview,
    required this.companyWebsite,
    required this.companyPhone,
    required this.email,
    required this.company_industry,
    required this.companySizeMin,
    required this.companySizeMax,
    required this.headQuarters,
    required this.companyLinkedinLink,
    required this.companyGithubLink,
    required this.companyFacebookLink,
    required this.companyTwitterLink,
    required this.companyInstagramLink,
    required this.companyLocation,
  });

  factory CompanyProfile.fromJson(Map<String, dynamic> json) {
    return CompanyProfile(
      companyId: json['company_id'],
      companyName: json['company_name'],
      companyImgUrl: json["company_image_url"],
      companySlogan: json['company_slogan'],
      companyCreatedAt: json['company_created_at'],
      companyOverview: json['company_overview'],
      companyWebsite: json['company_website'],
      companyPhone: json['company_phone'],
      email: json['company_email'],
      company_industry: json['company_industry'],
      companySizeMin: json['company_size_min'],
      companySizeMax: json['company_size_max'],
      headQuarters: json['head_quarters'],
      companyLinkedinLink: json['company_linkedin_link'],
      companyGithubLink: json['company_github_link'],
      companyFacebookLink: json['company_facebook_link'],
      companyTwitterLink: json['company_twitter_link'],
      companyInstagramLink: json['company_instagram_link'],
      companyLocation: (json['locations'] as List<dynamic>)
          .map((item) => Location.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'company_id': companyId,
      'company_name': companyName,
      'company_image_url':companyImgUrl,
      'company_slogan': companySlogan,
      'company_created_at': companyCreatedAt,
      'company_overview': companyOverview,
      'company_website': companyWebsite,
      'company_phone': companyPhone,
      'company_email': email,
      'company_industry': company_industry,
      'company_size_min': companySizeMin,
      'company_size_max': companySizeMax,
      'head_quarters': headQuarters,
      'company_linkedin_link': companyLinkedinLink,
      'company_github_link': companyGithubLink,
      'company_facebook_link': companyFacebookLink,
      'company_twitter_link': companyTwitterLink,
      'company_instagram_link': companyInstagramLink,
      'locations': companyLocation.map((e) => e.toJson()).toList(),
    };
  }
}
