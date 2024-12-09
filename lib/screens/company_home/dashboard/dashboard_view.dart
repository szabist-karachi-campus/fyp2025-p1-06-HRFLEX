import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_viewModel.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_widget.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked/stacked_annotations.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => DashboardViewmodel(),
      builder: (context, viewModel, child) {
        double height = MediaQuery.of(context).size.height;
        double width = MediaQuery.of(context).size.width;
        double appBatHeight = AppBar().preferredSize.height;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: const Text(
              "Dashboard",
              style: TextStyle(
                  fontFamily: "urbanist",
                  color: primaryLinear2,
                  fontWeight: FontWeight.w700),
            ),
            actions: [
              DashboardWidget().appBarActionIcon(height, "notification"),
            ],
          ),
          drawer: Drawer(
            child: Column(
              children: [
                SizedBox(height: height * 0.7),
                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Logout Confirmation'),
                          content:
                              const Text('Are you sure you want to logout?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                viewModel.logoutFun(context);
                              },
                              child: const Text('Logout'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    height: 40,
                    width: 100,
                    decoration: const BoxDecoration(color: primaryLinear2),
                    child: const Center(
                      child: Text(
                        "Logout",
                        style: TextStyle(
                            fontFamily: "Urbanist",
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          body: Stack(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // title
                    Container(
                      padding: EdgeInsets.symmetric(vertical: height * 0.02),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonWidgets().text(
                              text: "Good Morning",
                              fontSize: 14,
                              fontweight: FontWeight.w600,
                              color: Colors.black),
                          CommonWidgets().text(
                              text: GlobalizationCompany.company!.Companyname,
                              fontSize: 26,
                              fontweight: FontWeight.w700,
                              color: Colors.black),
                        ],
                      ),
                    ),

                    // dashboard container
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DashboardWidget().dashBoardContiner(height, width,
                            "Total Employee", "200", "total_employee"),
                        DashboardWidget().dashBoardContiner(
                            height, width, "Total Leave", "10", "total_leave"),
                      ],
                    ),
                    SizedBox(height: height * 0.02),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DashboardWidget().dashBoardContiner(
                            height, width, "Total Break", "80", "total_break"),
                        DashboardWidget().dashBoardContiner(height, width,
                            "Total Overtime", "27", "total_overtime"),
                      ],
                    ),

                    SizedBox(height: height * 0.02),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonWidgets().text(
                            text: "Tasks",
                            fontSize: 18,
                            fontweight: FontWeight.w600,
                            color: Colors.black),
                        CommonWidgets().text(
                            text: "See All",
                            fontSize: 14,
                            fontweight: FontWeight.w600,
                            color: primaryLinear1),
                      ],
                    ),

                    SizedBox(height: height * 0.01),

                    Container(
                      height: height * 0.23,
                      width: width,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [CommonWidgets().shadowBorder()],
                          borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        children: [
                          SizedBox(height: height * 0.01),
                          Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.03),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CommonWidgets().text(
                                        text: "40%",
                                        fontSize: 12,
                                        fontweight: FontWeight.w700,
                                        color: Colors.black),
                                    Stack(
                                      children: [
                                        Container(
                                          height: height * 0.008,
                                          width: width * 0.7,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: width * 0.02),
                                          decoration: const BoxDecoration(
                                              color: Color.fromRGBO(
                                                  217, 217, 217, 1),
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(8))),
                                        ),
                                        Container(
                                          height: height * 0.008,
                                          width: (width * 0.72) * 0.40,
                                          decoration: const BoxDecoration(
                                              gradient: LinearGradient(colors: [
                                                primaryLinear1,
                                                primaryLinear2
                                              ]),
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(8))),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                CommonWidgets().text(
                                    text: "Project Name",
                                    fontSize: 22,
                                    fontweight: FontWeight.w600,
                                    color: Colors.black),
                                CommonWidgets().text(
                                    text: "Task Title",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: Colors.black),
                                const Text(
                                  "Describe here what is the current progress of the task max 2 liners",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: "urbanist",
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(140, 135, 135, 1),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Divider(),
                          SizedBox(height: height * 0.006),
                          Row(
                            children: [
                              Container(
                                  height: height * 0.028,
                                  width: width * 0.25,
                                  margin: EdgeInsets.only(left: width * 0.03),
                                  decoration: BoxDecoration(
                                      color: mediumColor.withOpacity(0.24),
                                      borderRadius: BorderRadius.circular(4)),
                                  child: Center(
                                    child: CommonWidgets().text(
                                        text: "Medium Priority",
                                        fontSize: 10,
                                        fontweight: FontWeight.w600,
                                        color: mediumColor),
                                  )),
                              SizedBox(width: width * 0.04),
                              Row(
                                children: [
                                  Icon(Icons.calendar_month),
                                  SizedBox(width: width * 0.02),
                                  CommonWidgets().text(
                                      text: "20-8-2024",
                                      fontSize: 12,
                                      fontweight: FontWeight.w600,
                                      color: Colors.black),
                                ],
                              ),
                              SizedBox(width: width * 0.06),
                              Stack(
                                children: [
                                  Container(
                                    height: height * 0.03,
                                    width: height * 0.03,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: height * 0.03,
                                    margin:
                                        EdgeInsets.only(left: width * 0.025),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.yellow),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: height * 0.03,
                                    margin: EdgeInsets.only(left: width * 0.05),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.red),
                                  ),
                                  Container(
                                    height: height * 0.03,
                                    width: height * 0.03,
                                    margin:
                                        EdgeInsets.only(left: width * 0.075),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color.fromRGBO(62, 61, 61, 1)),
                                    child: Center(
                                      child: CommonWidgets().text(
                                          text: "+2",
                                          fontSize: 12,
                                          fontweight: FontWeight.w500,
                                          color: Colors.white),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              viewModel.isLoading == true
                  ? CommonWidgets()
                      .loadingAnimation(height + appBatHeight, width)
                  : Container(),
            ],
          ),
        );
      },
    );
  }
}
