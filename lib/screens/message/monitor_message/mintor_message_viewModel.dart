import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/chat_room.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/repositories/chat_room_repository.dart';
import 'package:hrflex/repositories/google_auth_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class MonitorMessageViewmodel extends BaseViewModel {
  bool isLoading = false;
  List<ChatRoom> rooms = [];
  List<ChatRoom> groups = [];
  late BuildContext context;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  MonitorMessageViewmodel(this.context);
  void oninit() {
    getAllRoomsForModerator();
  }

  Future<void> getAllRoomsForModerator() async {
    try {
      isLoading = true;
      notifyListeners();

      final List<ChatRoom> Chatrooms = await ChatRoomRepository()
          .getAllRoomsForModerator(GlobalizationCompany.company?.id ?? "");

      log("[ALl Rooms] $rooms");

      groups = Chatrooms.where((room) => room.isGroup == true).toList();
      rooms = Chatrooms.where((room) => room.isGroup == false).toList();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      log('Error fetching chat rooms: $e');
      CommonWidgets().snackBar("Something went Wrong!", context);
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> CompanylogoutFun(BuildContext context) async {
    LocalizationServices localizationServices = LocalizationServices();
    isLoading = true;
    notifyListeners();
    try {
      SharedPreferences _prefs = await SharedPreferences.getInstance();
      OneSignalNotificationServices().OneSignalLogout();
      _prefs.remove('Companylogined');
      await GoogleAuth(
          googleSignIn: GoogleSignIn(
        clientId:
            "688865258079-e6llsgvadsla48bqv3lt5cuq6ltt1fo5.apps.googleusercontent.com",
      )).logoutGoogle();

      await AuthRepository()
          .removeCompanyPlayerId(GlobalizationCompany.company?.id ?? "");

      localizationServices.removeCompany();
      localizationServices.removeCompanyInitalInfo();
      localizationServices.removeCompanyProfile();

      GlobalizationCompany.globalizationCompanyRemove();
      GlobalizationCompany.globalizationCompanyInfoRemove();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      log("error $e");
      isLoading = false;
      notifyListeners();
    }

    Navigator.of(context).pushNamedAndRemoveUntil(
      '/welcome',
      (route) => false,
    );
  }
}
