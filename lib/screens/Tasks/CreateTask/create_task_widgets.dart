import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/screens/Tasks/CreateTask/create_task_view_model.dart';

class CreateTaskWidgets {
  Widget UserWidget(
      double height, double width, int index, List<ProfileAll> users) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool selected = users[index].isSelected ?? false;
        return Container();
      },
    );
  }
}
