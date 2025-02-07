import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/screens/message/message_viewModel.dart';
import 'package:hrflex/screens/message/message_widgets.dart';
import 'package:stacked/stacked.dart';

class MessageView extends StatelessWidget {
  String role;
  MessageView(this.role);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    MessageWidgets messageWidgets = MessageWidgets();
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
                      .appBarProfile(width, height, scaffoldKey, "", "Message"))
              : AppBar(),
          body: Column(
            children: [
              SizedBox(height: height * 0.02),
              messageWidgets.messageWidget(width, height),
              messageWidgets.messageWidget(width, height),
              messageWidgets.messageWidget(width, height),
            ],
          ),
        );
      },
    );
  }
}
