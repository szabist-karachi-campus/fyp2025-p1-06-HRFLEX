import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class LocationDetailViewmodel extends BaseViewModel {
  TextEditingController address = TextEditingController();
  int? selectedDistance;
  List<int> distance = [10, 20, 30, 50, 100];

  String clockIn = "Clock In";
  String clockOut = "Clock out";

  bool isDefault = false;

  TextEditingController shiftTitle = TextEditingController();
}
