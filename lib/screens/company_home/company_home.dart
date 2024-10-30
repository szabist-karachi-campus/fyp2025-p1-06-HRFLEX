import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';

class CompanyHome extends StatefulWidget {
  const CompanyHome({super.key});

  @override
  State<CompanyHome> createState() => _CompanyHomeState();
}

class _CompanyHomeState extends State<CompanyHome> {
  @override
  Widget build(BuildContext context) {
    int selectedIndex = 0;
    final iconList = ["home", "employee", "tasks", "userProfile"];
    final titleList = ["Home", "Employees", "Tasks", "Profile"];
    return Scaffold(
      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        itemCount: 3,
        tabBuilder: (int index, bool isActive) {
          final color = isActive ? primaryLinear1 : nonActivebottomNavColor;
          return Column(
            children: [SvgPicture.asset("assets/svg/${iconList[index]}.svg")],
          );
        },
        activeIndex: 0,
        onTap: (value) {
          print(value);
        },
      ),
    );
  }
}
