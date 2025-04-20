import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/repositories/task_repository.dart';
import 'package:stacked/stacked.dart';

class ViewAllTaskViewModel extends BaseViewModel {
  List<Task> tasks = [];
  bool isLoading = false;
  CommonWidgets commonWidgets = CommonWidgets();
  String? id;
  late BuildContext context;

  ViewAllTaskViewModel(BuildContext _context) {
    context = _context;
    id = GlobalizationCompany.company?.id ??
        GlobalizationEmployee.employee?.company_id;

    getAllTasks(context, id!);
  }

  void getAllTasks(BuildContext context, String id) async {
    try {
      isLoading = true;
      notifyListeners();
      await TaskRepository().viewAllTask(id).then(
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
    } catch (e) {
      isLoading = false;
      notifyListeners();
      commonWidgets.snackBar("", context);
    }
  }
}
