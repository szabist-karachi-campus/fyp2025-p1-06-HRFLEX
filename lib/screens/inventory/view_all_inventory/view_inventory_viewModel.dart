// ignore_for_file: constant_pattern_never_matches_value_type

import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ViewInventoryViewmodel extends BaseViewModel {
  List<String> inventoryCategory = [
    "Laptop",
    "Desktop",
    "Monitor",
    "Keyboard",
    "Mouse",
    "Headset",
    "Printer",
    "Scanner",
    "Mobile Phone",
    "Tablet",
    "Projector",
    "Networking Equipment",
    "Furniture",
    "Stationery",
    "Software License",
    "External Hard Drive",
    "Camera",
    "Power Supply",
    "Tools",
    "Other"
  ];

  String getSvg() {
    switch (inventoryCategory) {
      case 'Laptop':
        return "laptop";
      case 'Desktop':
        return 'pc';
      case 'Monitor':
        return 'monitor';
      case 'Keyboard':
        return 'keyboard';
      case 'Mouse':
        return 'mouse';
      case 'Headset':
        return 'headset';
      case 'Printer':
        return 'printer';
      case 'Scanner':
        return 'scanner';
      case 'Mobile Phone':
        return 'phone';
      case 'Tablet':
        return 'tablet';
      case 'Projector':
        return 'projector';
      case 'Networking Equipment':
        return 'networking';
      case 'Furniture':
        return 'furniture';
      case 'Stationery':
        return 'stationery';
      case 'Software License':
        return 'license';
      case 'External Hard Drive':
        return 'hard_drive';
      case 'Camera':
        return 'camera';
      case 'Power Supply':
        return 'powersupply';
      case 'Tools':
        return 'tools';
      default:
        return "default_icon"; // Or handle appropriately
    }
  }
}
