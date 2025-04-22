import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/screens/Tasks/ViewAllTask/view_all_task_view_model.dart';
import 'package:stacked/stacked.dart';

class ViewAllTaskView extends StatelessWidget {
  String role;
  ViewAllTaskView(this.role, {super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    CommonWidgets commonWidgets = CommonWidgets();
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewAllTaskViewModel(context, role),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: commonWidgets.appBar(context, "All Tasks", true)),
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    ...List.generate(viewModel.tasks.length, (index) {
                      Task task = viewModel.tasks[index];
                      List<String> profileImages = task.assignedProfiles
                          .map((profile) => profile.profile.profileImage)
                          .toList();

                      return CommonWidgets().taskWidget(
                        context,
                        height,
                        width,
                        task,
                        profileImages,
                        () async {
                          final update = await Navigator.pushNamed(
                              context, "/create_task",
                              arguments: {'task': task});
                          String? id = GlobalizationCompany.company?.id ??
                              GlobalizationEmployee.employee?.company_id;
                          if (update == "update") {
                            viewModel.getAllTasks(id!);
                          }
                        },
                        () {
                          log("delete");
                          viewModel.deleteTask(task.id);
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
            viewModel.isLoading == true
                ? CommonWidgets().loadingAnimation(height, width)
                : Container(),
          ],
        );
      },
    );
  }
}
