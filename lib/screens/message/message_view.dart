import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/repositories/all_emp_message.dart';
import 'package:hrflex/screens/message/message_viewModel.dart';
import 'package:hrflex/screens/message/message_widgets.dart';
import 'package:intl/intl.dart';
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
            appBar: PreferredSize(
                preferredSize: Size(width, appBarHeight),
                child: CommonWidgets().appBarProfile(width, height, scaffoldKey,
                    role == "company" ? "company" : "emp", "Message")),
            body: FutureBuilder<List<Empoloyee>>(
              future: AllEmpMessage().all_emp_message(
                  GlobalizationEmployee.employee?.company_id ??
                      GlobalizationCompany.company?.id ??
                      ""),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (snapshot.hasError) {
                  Center(child: Text('Error: ${snapshot.error}'));
                }
                if (snapshot.hasData &&
                    snapshot.data != null &&
                    snapshot.data!.isNotEmpty) {
                  return Column(
                    children: [
                      SizedBox(height: height * 0.02),
                      Expanded(
                        child: ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index) {
                            final employee = snapshot.data![index];
                            DateFormat format = DateFormat("DD/MMM/yyyy");
                            return MessageWidgets().messageWidget(
                                width, height, context, employee);
                          },
                        ),
                      ),
                    ],
                  );
                } else {
                  return Center(
                    child: CommonWidgets().italicText(
                        text: "No Employee Found",
                        fontSize: 16,
                        fontweight: FontWeight.w500,
                        color: Colors.black),
                  );
                }
              },
            ));
      },
    );
  }
}
