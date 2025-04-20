import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/repositories/task_repository.dart';
import 'package:stacked/stacked.dart';

class CreateTaskViewModel extends BaseViewModel {
  String? id;
  bool isLoading = false;
  String selectedPriority = "Medium";
  TextEditingController projectTitle = TextEditingController();
  TextEditingController taskTitle = TextEditingController();
  TextEditingController taskDescription = TextEditingController();
  List<ProfileAll> profileAll = [];
  List<ProfileAll> selectedUser = [];
  List<String> selectedEmpIds = [];

  Future<void> onReady(String id) async {
    profileAll = await ProfileRepository().getEmployeeProfiles(id);
    notifyListeners();
  }

  CreateTaskViewModel() {
    if (kDebugMode) {
      projectTitle.text = "NOtiifacation test";
      taskDescription.text = "this is task desct[tion]";
      taskTitle.text = "title of the task";
    }
    id = GlobalizationCompany.company?.id ??
        GlobalizationEmployee.employee?.id ??
        "";

    onReady(id ?? "");
  }

  void getAllSelectedUsers() {
    selectedUser = profileAll.where((user) => user.isSelected == true).toList();
    if (selectedUser.length > 0) {
      selectedEmpIds = profileAll
          .where((user) => user.isSelected == true)
          .map((user) => user.overview.employee_id)
          .toList()
          .cast<String>();
    }
    notifyListeners();

    log(selectedUser.length.toString());
  }

  void createTask(
      String companyId,
      String createdById,
      String createdByType,
      List<String> assignedEmpIds,
      String projectName,
      String taskTitle,
      String taskDescription,
      String priority,
      BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();

      await TaskRepository()
          .createTask(
              companyId: companyId,
              createdById: createdById,
              createdByType: createdByType,
              assignedEmpIds: assignedEmpIds,
              projectName: projectName,
              taskTitle: taskTitle,
              taskDescription: taskDescription,
              priority: priority)
          .then(
        (value) {
          if (value == true) {
            Navigator.pop(context);
            CommonWidgets().successSnackBar("Task Added", context);
          } else {
            CommonWidgets().snackBar(value, context);
          }
        },
      );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Server Error", context);
    }
  }
}
