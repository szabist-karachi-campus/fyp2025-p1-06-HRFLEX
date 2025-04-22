import 'package:flutter/material.dart';
import 'package:hrflex/models/profile_all.dart';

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
