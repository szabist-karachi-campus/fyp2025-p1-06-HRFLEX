import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/CompanyStats.dart';
import 'package:hrflex/models/profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/repositories/dashboard_repo.dart';
import 'package:hrflex/repositories/google_auth_repository.dart';
import 'package:hrflex/repositories/task_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class DashboardViewmodel extends BaseViewModel {
  bool? isLoading;
  List<Task> tasks = [];
  bool isStatesLoading = false;
  late BuildContext context;

  List<ProfileAll> employeeLists = [];
  List<ProfileAll> employeeLeaveLists = [];
  List<ProfileAll> breakEmployeeList = [];
  List<ProfileAll> presentEmployeeList = [];

  int totalEmp = 0;
  int totalLeaves = 0;
  int totalBreaks = 0;
  int totalPresent = 0;

  DashboardViewmodel(BuildContext _context) {
    context = _context;

    getAllTasks();
    getDashboardData();
  }

  Future<void> getAllTasks() async {
    await TaskRepository()
        .viewAllTask(GlobalizationCompany.company?.id ?? "")
        .then(
      (value) {
        if (value[0] == true) {
          tasks = value[1];
          notifyListeners();

          notifyListeners();
        } else {
          CommonWidgets().snackBar(value[0], context);
        }
      },
    );
  }

  Future<void> logoutFun(BuildContext context) async {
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

  String getGreetingMessage() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 18) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  void deleteTask(taskId) async {
    isLoading = true;
    notifyListeners();
    try {
      await TaskRepository().deleteTask(taskId).then(
        (value) {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            getAllTasks();
            CommonWidgets().successSnackBar('Successfully Delete', context);
          } else {
            isLoading = false;
            notifyListeners();
            getAllTasks();
            CommonWidgets().snackBar(value, context);
          }
        },
      );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Somthing went Wrong", context);
    }
  }

  void getDashboardData() async {
    CommonWidgets commonWidgets = CommonWidgets();
    try {
      isStatesLoading = true;
      notifyListeners();
      await DashboardRepo()
          .get_company_dashBoard_data(GlobalizationCompany.company?.id ?? "")
          .then(
        (value) {
          if (value[0] == true) {
            Companystats states = value[1];
            totalEmp = states.employee;
            totalLeaves = states.leaves;
            totalBreaks = states.totalBreak;
            totalPresent = states.totalPresent;

            employeeLists = value[2];
            employeeLeaveLists = value[3];
            breakEmployeeList = value[4];
            presentEmployeeList = value[5];
            isStatesLoading = false;
            notifyListeners();
          } else {
            commonWidgets.snackBar(value[0], context);
            isStatesLoading = false;
            notifyListeners();
          }
        },
      );
    } catch (e) {
      isStatesLoading = false;
      notifyListeners();
      log("error $e");
      commonWidgets.snackBar("Can not get data ", context);
    }
  }
}
