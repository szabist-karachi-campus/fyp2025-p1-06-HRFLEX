import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/screens/Tasks/CreateTask/create_task_view_model.dart';
import 'package:stacked/stacked.dart';

class CreateTaskView extends StatelessWidget {
  Task? task;
  CreateTaskView(this.task, {super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    double statusBarHeight = MediaQuery.of(context).padding.top;

    return ViewModelBuilder.reactive(
      viewModelBuilder: () => CreateTaskViewModel(task, context),
      builder: (context, viewModel, child) {
        CommonWidgets commonWidgets = CommonWidgets();
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                preferredSize: Size(width, appBarHeight),
                child: commonWidgets.appBar(
                    context,
                    "${viewModel.isInEditPage == true ? "Update" : "Create"} Task",
                    true),
              ),
              body: SingleChildScrollView(
                child: Form(
                  key: viewModel.formKey,
                  child: SizedBox(
                    width: width,
                    height: height - appBarHeight - statusBarHeight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: height * 0.02),
                        commonWidgets.Input(
                          icon: "",
                          height: height,
                          width: width,
                          fun: viewModel.validateRequiredField,
                          controller: viewModel.projectTitle,
                          hintText: "Project Title",
                          keyboardType: TextInputType.name,
                          verticalPadding: height * 0.02,
                        ),
                        SizedBox(height: height * 0.02),
                        Container(
                          height: height * 0.065,
                          margin:
                              EdgeInsets.symmetric(horizontal: width * 0.06),
                          width: width,
                          decoration: BoxDecoration(
                            color: searchBar,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return Dialog(
                                    backgroundColor: Colors.transparent,
                                    child: StatefulBuilder(
                                      builder: (context, setState) {
                                        return Container(
                                          height: height * 0.7,
                                          padding: EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Column(
                                            children: [
                                              Expanded(
                                                child: ListView.builder(
                                                  itemCount: viewModel
                                                      .profileAll.length,
                                                  itemBuilder:
                                                      (context, index) {
                                                    final user = viewModel
                                                        .profileAll[index];
                                                    return ListTile(
                                                      onTap: () {
                                                        setState(() {
                                                          user.isSelected =
                                                              !(user.isSelected ??
                                                                  false);
                                                        });
                                                      },
                                                      leading: Container(
                                                        height: height * 0.06,
                                                        width: height * 0.06,
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color: Colors
                                                              .grey.shade300,
                                                        ),
                                                        child: ClipOval(
                                                          child: user.profile
                                                                      .profile_image ==
                                                                  ""
                                                              ? SvgPicture.asset(
                                                                  "assets/svg/profileImg.svg")
                                                              : Image.network(user
                                                                  .profile
                                                                  .profile_image!),
                                                        ),
                                                      ),
                                                      title: commonWidgets.text(
                                                        text:
                                                            user.overview.name,
                                                        fontSize: 16,
                                                        fontweight:
                                                            FontWeight.w600,
                                                        color: Colors.black,
                                                      ),
                                                      subtitle:
                                                          commonWidgets.text(
                                                        text: user
                                                            .profile.jobTitle,
                                                        fontSize: 14,
                                                        fontweight:
                                                            FontWeight.w500,
                                                        color: Colors
                                                            .grey.shade600,
                                                      ),
                                                      trailing: Icon(
                                                        user.isSelected == true
                                                            ? Icons.check_circle
                                                            : Icons
                                                                .check_circle_outline,
                                                        color:
                                                            user.isSelected ==
                                                                    true
                                                                ? primaryLinear2
                                                                : Colors.grey
                                                                    .shade500,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                              SizedBox(height: height * 0.02),
                                              commonWidgets.PrimaryButton(
                                                height * 0.05,
                                                width,
                                                "Add",
                                                primaryLinear2,
                                                Colors.white,
                                                () {
                                                  viewModel
                                                      .getAllSelectedUsers();
                                                  Navigator.pop(context);
                                                },
                                              ),
                                              SizedBox(height: height * 0.02),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              );
                            },
                            child: Center(
                              child: viewModel.selectedUser.isNotEmpty
                                  ? commonWidgets.italicText(
                                      text: "Contributor Addded",
                                      fontSize: 16,
                                      fontweight: FontWeight.w300,
                                      color: Colors.black)
                                  : commonWidgets.text(
                                      text: "Add Contributor",
                                      fontSize: 16,
                                      fontweight: FontWeight.w500,
                                      color: Colors.grey.shade700,
                                    ),
                            ),
                          ),
                        ),
                        SizedBox(height: height * 0.02),
                        Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: width * 0.08),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              commonWidgets.text(
                                text: "Priority",
                                fontSize: 16,
                                fontweight: FontWeight.w600,
                                color: Colors.black,
                              ),
                              SizedBox(height: height * 0.01),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children:
                                    ["High", "Medium", "Low"].map((priority) {
                                  final isSelected =
                                      viewModel.selectedPriority == priority;
                                  return GestureDetector(
                                    onTap: () {
                                      viewModel.selectedPriority = priority;
                                      viewModel.notifyListeners();
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: height * 0.012,
                                          horizontal: width * 0.08),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? primaryLinear1
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                            color: isSelected
                                                ? primaryLinear1
                                                : Colors.grey.shade400),
                                      ),
                                      child: Text(
                                        priority,
                                        style: TextStyle(
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: height * 0.02),
                        commonWidgets.Input(
                            icon: "",
                            height: height,
                            width: width,
                            fun: viewModel.validateRequiredField,
                            controller: viewModel.taskTitle,
                            hintText: "Task Title",
                            keyboardType: TextInputType.name,
                            verticalPadding: height * 0.02),
                        SizedBox(height: height * 0.02),
                        commonWidgets.Input(
                            icon: "",
                            height: height,
                            width: width,
                            fun: viewModel.validateRequiredField,
                            controller: viewModel.taskDescription,
                            hintText: "Task Descriptions",
                            keyboardType: TextInputType.name,
                            verticalPadding: height * 0.02),
                        if (viewModel.isInEditPage == true) ...[
                          SizedBox(height: height * 0.02),
                          commonWidgets.Input(
                            icon: "",
                            height: height,
                            width: width,
                            fun: viewModel.validatePercentage,
                            controller: viewModel.progress,
                            hintText: "Progress 0 - 100",
                            keyboardType: TextInputType.number,
                            verticalPadding: height * 0.02,
                          ),
                        ],
                        const Spacer(),
                        SizedBox(height: height * 0.01),
                        commonWidgets.PrimaryButton(
                          height * 0.075,
                          width,
                          viewModel.isInEditPage
                              ? "Update Task"
                              : "Create Task",
                          primaryLinear1,
                          Colors.white,
                          () {
                            String? CompanyId =
                                GlobalizationEmployee.employee?.id == null
                                    ? GlobalizationCompany.company!.id
                                    : GlobalizationEmployee.employee!.id;

                            String type =
                                GlobalizationEmployee.employee?.id == null
                                    ? "comp"
                                    : "emp";

                            bool isValidate =
                                viewModel.formKey.currentState!.validate();

                            if (isValidate == true) {
                              if (viewModel.isInEditPage == true) {
                                viewModel.updateTask(
                                    viewModel.selectedEmpIds,
                                    viewModel.projectTitle.text,
                                    viewModel.taskTitle.text,
                                    viewModel.taskDescription.text,
                                    viewModel.selectedPriority,
                                    viewModel.progress.text);
                              } else {
                                viewModel.createTask(
                                    CompanyId!,
                                    viewModel.id!,
                                    type,
                                    viewModel.selectedEmpIds,
                                    viewModel.projectTitle.text,
                                    viewModel.taskTitle.text,
                                    viewModel.taskDescription.text,
                                    viewModel.selectedPriority,
                                    context);
                              }
                            }
                          },
                        ),
                        SizedBox(height: height * 0.02),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            viewModel.isLoading == true
                ? CommonWidgets().loadingAnimation(height, width)
                : Container()
          ],
        );
      },
    );
  }
}
