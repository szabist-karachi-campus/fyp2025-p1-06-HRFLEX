import 'package:hrflex/models/Shifts.dart';
import 'package:hrflex/models/coordinate.dart';

class Location {
  String? id;
  String googleAddress;
  String address;
  String addressTitle;
  Coordinates coordinates;
  int range;
  List<Shift> shifts;
  bool isDefault;

  Location({
    this.id,
    required this.googleAddress,
    required this.address,
    required this.addressTitle,
    required this.coordinates,
    required this.range,
    required this.shifts,
    required this.isDefault,
  });

  // From JSON
  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json["_id"] ?? "",
      googleAddress: json['google_address'] as String,
      address: json['address'] as String,
      addressTitle: json['addressTitle'] as String,
      coordinates: Coordinates.fromJson(json['coordinates']),
      range: json['range'] as int,
      shifts: (json['shifts'] as List<dynamic>)
          .map((e) => Shift.fromJson(e))
          .toList(),
      isDefault: json['isDefault'] as bool,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'google_address': googleAddress,
      'address': address,
      'addressTitle': addressTitle,
      'coordinates': coordinates.toJson(),
      'range': range,
      'shifts': shifts.map((e) => e.toJson()).toList(),
      'isDefault': isDefault,
    };
  }
}
