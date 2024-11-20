import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/screens/hr_home/hr_home_viewModel.dart';
import 'package:stacked/stacked.dart';

class HrHomeView extends StatelessWidget {
  const HrHomeView({super.key});

  @override
  Widget build(context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => HrHomeViewmodel(),
      onViewModelReady: (viewModel) async => await viewModel.onready(),
      builder: (context, viewModel, child) {
        double height = MediaQuery.of(context).size.height;
        double width = MediaQuery.of(context).size.width;
        return Scaffold(
          appBar: AppBar(),
          drawer: Drawer(
            child: Column(
              children: [
                SizedBox(height: height * 0.7),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, '/add_employee');
                  },
                  child: Container(
                    height: height * 0.06,
                    width: 150,
                    decoration: BoxDecoration(color: primaryLinear2),
                    child: Center(
                      child: Text(
                        "Employee Add",
                        style: TextStyle(
                            fontFamily: "Urbanist",
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Logout Confirmation'),
                          content: Text('Are you sure you want to logout?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                viewModel.logout(context);
                              },
                              child: Text('Logout'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    height: height * 0.06,
                    width: 100,
                    decoration: BoxDecoration(color: primaryLinear2),
                    child: Center(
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
          body: Center(
              child: Text(
                  "Welcome ${GlobalizationEmployee.employee!.employeeName}")),
        );
      },
    );
  }
}
