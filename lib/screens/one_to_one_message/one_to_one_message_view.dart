import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/screens/one_to_one_message/one_to_one_message_viewModel.dart';
import 'package:stacked/stacked.dart';

class OneToOneMessageView extends StatelessWidget {
  Empoloyee employee;
  OneToOneMessageView(this.employee, {super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => OneToOneMessageViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child:
                  CommonWidgets().appBar(context, employee.employeeName, true)),
        );
      },
    );
  }
}
