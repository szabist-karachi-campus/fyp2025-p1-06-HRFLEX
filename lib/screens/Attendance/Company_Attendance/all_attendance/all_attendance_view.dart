import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';

class AllAttendanceView extends StatelessWidget {
  
  const AllAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(width, appBarHeight),
          child: CommonWidgets().appBar(context, "Attendance", true)),
    );
  }
}
