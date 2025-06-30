import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/chat_room.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/repositories/chat_room_repository.dart';
import 'package:hrflex/repositories/google_auth_repository.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class MessageViewmodel extends BaseViewModel {
  late BuildContext context;
  List<ProfileAll> profileAll = [];
  TextEditingController groupNamecontroller = TextEditingController();
  bool isloading = false;
  TextEditingController controller = TextEditingController();

  List<ChatRoom> chatRooms = [];

  MessageViewmodel(this.context);

  Future<ChatRoom?> createChatRoom({
    required List<String> selectedIds,
    required String companyId,
    required String creatorId,
    required bool isGroup,
    String? groupName,
  }) async {
    try {
      ChatRoomRepository chatRoomRepository = ChatRoomRepository();
      final room = await chatRoomRepository.createRoom(
        participantIds: selectedIds,
        companyId: companyId,
        creatorId: creatorId,
        isGroup: isGroup,
        name: groupName,
      );
      return room;
    } catch (e) {
      CommonWidgets().snackBar("Something went wrong!", context);
      print("Failed to create chat: $e");
      return null;
    }
  }

  Future<bool> getProfile() async {
    final id = GlobalizationCompany.company?.id ??
        GlobalizationEmployee.employee?.company_id ??
        "";

    profileAll = await ProfileRepository().getEmployeeProfiles(id);
    notifyListeners();

    if (profileAll.isNotEmpty) {
      return true;
    }
    CommonWidgets().snackBar("Something went wrong!", context);
    return false;
  }

  @override
  void dispose() {
    groupNamecontroller.dispose();
    super.dispose();
  }

  Future<void> loadChatRooms({
    required String companyId,
    required String userId,
  }) async {
    try {
      isloading = true;
      final rooms = await ChatRoomRepository().fetchChatRoomsByCompanyAndUser(
        companyId: companyId,
        userId: userId,
      );
      chatRooms = rooms;
      isloading = false;
      notifyListeners(); // Explicitly notify if needed
    } catch (e) {
      log('Error fetching chat rooms: $e');
      isloading = false;
      notifyListeners();
    } finally {
      isloading = false;
      notifyListeners();
    }
  }

   Future<void> CompanylogoutFun(BuildContext context) async {
    LocalizationServices localizationServices = LocalizationServices();
    isloading = true;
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

      isloading = false;
      notifyListeners();
    } catch (e) {
      log("error $e");
      isloading = false;
      notifyListeners();
    }

    Navigator.of(context).pushNamedAndRemoveUntil(
      '/welcome',
      (route) => false,
    );
  }



}
