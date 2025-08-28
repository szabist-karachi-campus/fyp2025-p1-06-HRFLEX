import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/repositories/task_repository.dart';
import 'package:stacked/stacked.dart';

class CreateTaskViewModel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  String? id;
  bool isLoading = false;
  String selectedPriority = "Medium";
  TextEditingController projectTitle = TextEditingController();
  TextEditingController taskTitle = TextEditingController();
  TextEditingController taskDescription = TextEditingController();
  TextEditingController progress = TextEditingController();
  List<ProfileAll> profileAll = [];
  List<ProfileAll> selectedUser = [];
  List<String> selectedEmpIds = [];
  BuildContext context;

  Task? task;
  bool isInEditPage = false;

  void onEditReady(Task? task) {
    for (var element in profileAll) {
      if (task?.assignedEmployeesId.contains(element.overview.employee_id) ==
          true) {
        element.isSelected = true;
        selectedUser.add(element);

        getAllSelectedUsers();
      } else {
        element.isSelected = false;
      }
    }
    projectTitle.text = task?.projectName ?? "";
    taskTitle.text = task?.taskAllTitle.last ?? "";
    taskDescription.text = task?.taskAllDescription.last ?? "";
    progress.text = task?.progressPercentage == 0
        ? ""
        : task?.progressPercentage.toString() ?? "";
    selectedPriority = task?.priority ?? "";
  }

  Future<void> onReady(String id) async {
    profileAll = await ProfileRepository().getEmployeeProfiles(id);
    notifyListeners();
    if (task != null) {
      isInEditPage = true;
      onEditReady(task);
    }
  }

  CreateTaskViewModel(this.task, this.context) {
    id = GlobalizationCompany.company?.id ??
        GlobalizationEmployee.employee?.company_id ??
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
            isLoading = false;
            notifyListeners();
            Navigator.pop(context);
            CommonWidgets().successSnackBar("Task Added", context);
          } else {
            isLoading = false;
            notifyListeners();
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

  String? validatePercentage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a percentage';
    }

    // Allow only numbers and optional decimal point
    final regex = RegExp(r'^\d+(\.\d+)?$');
    if (!regex.hasMatch(value)) {
      return 'Only numbers are allowed';
    }

    final double? percent = double.tryParse(value);
    if (percent == null || percent < 0 || percent > 100) {
      return 'Percentage must be between 0 and 100';
    }

    return null;
  }

  Future<void> updateTask(
    List<String> assignedEmpIds,
    String projectName,
    String taskTitle,
    String taskDescription,
    String priority,
    String progressPercentage,
  ) async {
    isLoading = true;
    notifyListeners();

    await TaskRepository()
        .editTask(
            taskId: task?.id ?? "",
            assignedEmployeesId: assignedEmpIds,
            projectName: projectName,
            taskTitle: taskTitle,
            taskDescription: taskDescription,
            priority: priority,
            progressPercentage: int.parse(progressPercentage))
        .then(
      (value) {
        if (value == true) {
          isLoading = false;
          notifyListeners();

          CommonWidgets().successSnackBar("Task Updated", context);
          Navigator.pop(context, 'update');
        } else {
          isLoading = false;
          notifyListeners();
          CommonWidgets().snackBar(value, context);
        }
      },
    );
  }

  String? validateRequiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Field can not empty';
    }
    if (value.length < 3) {
      return 'Filed must be at least 3 characters';
    }
    return null;
  }
}
