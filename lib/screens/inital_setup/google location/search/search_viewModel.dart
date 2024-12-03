import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:stacked/stacked.dart';
import 'package:http/http.dart' as http;

class SearchViewmodel extends BaseViewModel {
  TextEditingController search = TextEditingController();
  final String apiKey = 'AIzaSyAJYVe_Cll7OPLeMHlfO2T6f4MswRIgUe0';
  String token = "1234567890";
  List<dynamic> listOfLocation = [];

  void placeSuggestion(String input) async {
    try {
      String _baseurl =
          "https://maps.googleapis.com/maps/api/place/autocomplete/json";
      String request = "$_baseurl?input=$input&key=$apiKey&sessiontoken=$token";
      var response = await http.get(Uri.parse(request));

      var data = json.decode(response.body);

      if (response.statusCode == 200) {
        listOfLocation = json.decode(response.body)['predictions'];
        notifyListeners();
      } else {}
    } catch (e) {
      log(e.toString());
    }
  }

  void getLatLngFromAddress(BuildContext context, String address) async {
    try {
      // Get the list of locations (latitude and longitude) from the address
      List<Location> locations = await locationFromAddress(address);

      if (locations.isNotEmpty) {
        Location location = locations.first;
        double latitude = location.latitude;
        double longitude = location.longitude;

        LatLng finalLocation = LatLng(latitude, longitude);
        Navigator.of(context).pop(finalLocation);
      } else {
        print("No locations found for the given address.");
      }
    } catch (e) {
      print("Error occurred: $e");
    }
  }
}
