import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/repositories/location_permission_service.dart';
import 'package:stacked/stacked.dart';
import 'package:geocoding/geocoding.dart';

class GoogleLocationViewmodel extends BaseViewModel {
  bool isLoading = false;
  TextEditingController address = TextEditingController();
  LocationPermissionService locationPermissionService =
      LocationPermissionService();

  BitmapDescriptor? marker;

  String googleAddress = "";

  final Completer<GoogleMapController> mapcontroller =
      Completer<GoogleMapController>();

  LatLng? currentLocation;

  Future<void> onReady(BuildContext context) async {
    final currpos = await fetchLocation(context);
    getAddress(currpos!);
  }

  Future<LatLng?> fetchLocation(BuildContext context) async {
    Position? position =
        await locationPermissionService.getCurrentLocation(context);
    if (position != null) {
      currentLocation = LatLng(position.latitude, position.longitude);
      notifyListeners();
      return currentLocation;
    } else {
      CommonWidgets().snackBar("Failed to get current Location", context);
    }
  }

  Future<void> cameratoCurrentPostion(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    Position? position =
        await locationPermissionService.getCurrentLocation(context);

    if (position != null) {
      final GoogleMapController controller = await mapcontroller.future;
      CameraPosition _newCameraPosition = CameraPosition(
          target: LatLng(position.latitude, position.longitude), zoom: 18);

      await controller
          .animateCamera(CameraUpdate.newCameraPosition(_newCameraPosition))
          .then((e) {
        isLoading = false;
        notifyListeners();
      });
    }
  }

  Future<void> getAddress(LatLng currentLocation) async {
    List<Placemark> placemarks = await placemarkFromCoordinates(
        currentLocation.latitude, currentLocation.longitude);

    final googleMapAddress = placemarks.first;

    googleAddress =
        "${googleMapAddress.street}, ${googleMapAddress.locality}, ${googleMapAddress.administrativeArea}, ${googleMapAddress.country}";
    notifyListeners();
  }

  Future<void> cameraToPosition(BuildContext context, LatLng pos) async {
    isLoading = true;
    notifyListeners();

    final GoogleMapController controller = await mapcontroller.future;
    CameraPosition _newCameraPosition =
        CameraPosition(target: LatLng(pos.latitude, pos.longitude), zoom: 18);

    await controller
        .animateCamera(CameraUpdate.newCameraPosition(_newCameraPosition))
        .then((e) {
      isLoading = false;
      notifyListeners();
    });
  }




}
