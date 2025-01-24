import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/message/message_viewModel.dart';
import 'package:stacked/stacked.dart';

class MessageView extends StatelessWidget {
  String role;
  MessageView(this.role);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => MessageViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          key: scaffoldKey,
          backgroundColor: Colors.white,
          appBar: role == "emp"
              ? PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: CommonWidgets()
                      .appBarProfile(width, height, scaffoldKey, ""))
              : AppBar(),
        );
      },
    );
  }
}
