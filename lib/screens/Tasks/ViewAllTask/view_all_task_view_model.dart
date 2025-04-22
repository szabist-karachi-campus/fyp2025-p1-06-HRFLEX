import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/repositories/task_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:stacked/stacked.dart';

class ViewAllTaskViewModel extends BaseViewModel {
  List<Task> tasks = [];
  bool isLoading = false;
  CommonWidgets commonWidgets = CommonWidgets();
  String? id;
  late BuildContext context;
  String role;

  ViewAllTaskViewModel(BuildContext _context, this.role) {
    context = _context;
    id = GlobalizationCompany.company?.id ??
        GlobalizationEmployee.employee?.company_id;

    getAllTasks(context, id!);
  }

  void getAllTasks(BuildContext context, String id) async {
    TaskRepository taskRepository = TaskRepository();

    try {
      isLoading = true;
      notifyListeners();
      if (role == "emp") {
        Empoloyee empoloyee = await LocalizationServices().getEmployee();
        if (empoloyee.role != "hr") {
          await taskRepository
              .getEmpTask(GlobalizationEmployee.employee?.id ?? "", id)
              .then(
            (value) {
              if (value[0] == true) {
                tasks = value[1];
                isLoading = false;
                notifyListeners();
              } else {
                commonWidgets.snackBar(value[0], context);
                isLoading = false;
                notifyListeners();
              }
            },
          );
        } else {
          await taskRepository.viewAllTask(id).then(
            (value) {
              if (value[0] == true) {
                tasks = value[1];
                isLoading = false;
                notifyListeners();
              } else {
                commonWidgets.snackBar(value[0], context);
                isLoading = false;
                notifyListeners();
              }
            },
          );
        }
      } else {
        await taskRepository.viewAllTask(id).then(
          (value) {
            if (value[0] == true) {
              tasks = value[1];
              isLoading = false;
              notifyListeners();
            } else {
              commonWidgets.snackBar(value[0], context);
              isLoading = false;
              notifyListeners();
            }
          },
        );
      }
    } catch (e) {
      isLoading = false;
      notifyListeners();
      commonWidgets.snackBar("", context);
    }
  }
}
