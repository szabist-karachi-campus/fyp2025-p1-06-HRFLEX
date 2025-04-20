import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/Tasks/ViewAllTask/view_all_task_view_model.dart';
import 'package:stacked/stacked.dart';

class ViewAllTaskView extends StatelessWidget {
  const ViewAllTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    CommonWidgets commonWidgets = CommonWidgets();
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewAllTaskViewModel(context),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              appBar: PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: commonWidgets.appBar(context, "All Tasks", true)),
              body: Column(
                children: [
                  ...List.generate(
                    viewModel.tasks.length,
                    (index) {
                      log(viewModel.tasks[index].id.toString());
                      return commonWidgets.taskWidget(
                        height,
                        width,
                        viewModel.tasks[index].projectName,
                        viewModel.tasks[index].taskAllTitle.last,
                        viewModel.tasks[index].taskAllDescription.last,
                        viewModel.tasks[index].progressPercentage,
                        viewModel.tasks[index].priority,
                        viewModel.tasks[index].taskAllDateEdited.first,
                      );
                    },
                  )
                ],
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
