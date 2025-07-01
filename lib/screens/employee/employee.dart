import 'dart:developer';

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/screens/all_employee/all_employee_view.dart';
import 'package:hrflex/screens/employee/dashboard_employee/dashboard_employee_view.dart';
import 'package:hrflex/screens/employee/profile/profile_view.dart';
import 'package:hrflex/screens/message/message_view.dart';

class Employee extends StatefulWidget {
  const Employee({super.key});

  @override
  State<Employee> createState() => _EmployeeState();
}

class _EmployeeState extends State<Employee> {
  int selectedIndex = 0;
  final iconList = ["home", "employee", "msg", "prf"];
  final titleList = ["Home", "Employees", "Message", "Profile"];
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    List<Widget> _widgetOptions = <Widget>[
      DashboardEmployeeView(),
      AllEmployeeView('emp'),
      MessageView('emp'),
      ProfileView('self'),
    ];

    return Scaffold(
      body: _widgetOptions.elementAt(selectedIndex),
      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        itemCount: 4,
        tabBuilder: (int index, bool isActive) {
          final color =
              isActive ? primaryLinear1 : Color.fromRGBO(189, 189, 189, 1);
          return Column(
            children: [
              Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 5),
                  child: SvgPicture.asset(
                    "assets/svg/${iconList[index]}.svg",
                    color: color,
                  )),
              Text(
                titleList[index],
                style: TextStyle(
                    fontFamily: "Urbanist",
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: color),
              ),
            ],
          );
        },
        gapLocation: GapLocation.none,
        activeIndex: selectedIndex,
        onTap: (value) {
          log(value.toString());
          setState(() {
            selectedIndex = value;
          });
          log(selectedIndex.toString());
        },
        height: height * 0.08,
      ),
    );
  }
}
