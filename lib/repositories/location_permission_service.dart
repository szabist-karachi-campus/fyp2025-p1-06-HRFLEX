import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationPermissionService {
  Future<dynamic> requestLocationPermission(BuildContext context) async {
    PermissionStatus status = await Permission.location.request();

    if (status.isDenied) {
      // Ask again if the user denies the first time
      status = await Permission.location.request();
      if (status.isDenied) {
        // If still denied, show dialog and open settings
        bool openSettings = await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Location Permission Needed'),
              content: Text(
                  'The app needs location access to function properly. Please enable it in settings.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text('Open Settings'),
                ),
              ],
            );
          },
        );

        if (openSettings == true) {
          await openAppSettings();
        }
      }
    } else if (status.isPermanentlyDenied) {
      // Directly open settings if permission is permanently denied
      bool openSettings = await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Location Permission Needed'),
            content: Text(
                'The app needs location access to function properly. Please enable it in settings.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text('Open Settings'),
              ),
            ],
          );
        },
      );

      if (openSettings == true) {
        await openAppSettings();
      }
    } else if (status.isGranted) {
      // Permission granted

      return true;
    }
  }

  Future<Position?> getCurrentLocation(BuildContext context) async {
    // Check and request location permission
    bool permissionGranted = await requestLocationPermission(context) ?? false;

    if (permissionGranted) {
      // Fetch the current location
      if (Platform.isAndroid) {
        Position position = await Geolocator.getCurrentPosition(
          locationSettings: AndroidSettings(
            accuracy: LocationAccuracy.high,
          ),
        );
        return position;
      }

      if (Platform.isIOS) {
        Position position = await Geolocator.getCurrentPosition(
          locationSettings: AppleSettings(accuracy: LocationAccuracy.high),
        );
        return position;
      }
    } else {
      // Return null if permission is not granted
      return null;
    }
  }
}
