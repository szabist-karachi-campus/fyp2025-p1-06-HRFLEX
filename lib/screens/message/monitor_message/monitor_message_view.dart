import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/chat_room.dart';
import 'package:hrflex/screens/message/message_widgets.dart';
import 'package:hrflex/screens/message/monitor_message/mintor_message_viewModel.dart';
import 'package:hrflex/screens/message/monitor_message/monitor_message_widget.dart';
import 'package:hrflex/services/local_notification_service.dart';
import 'package:stacked/stacked.dart';

class MonitorMessageView extends StatelessWidget {
  MonitorMessageView({super.key});

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final notificationServicer = NotificationService();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => MonitorMessageViewmodel(context),
      onViewModelReady: (viewModel) => viewModel.oninit(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          key: scaffoldKey,
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child: CommonWidgets().appBarProfile(
                  width, height, scaffoldKey, "company", "Message",notificationServicer)),
          drawer: CommonWidgets().companyDrawerWidget(
            width,
            height,
            context,
            () {
              viewModel.CompanylogoutFun(context);
            },
          ),
          body: Column(
            children: [
              SizedBox(height: height * 0.02),

              // Groups Section
              if (viewModel.groups.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: const Row(
                    children: [
                      Icon(Icons.group, color: primaryLinear1),
                      SizedBox(width: 8),
                      Text(
                        "Channels",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.01),
                Container(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: viewModel.groups.length,
                    itemBuilder: (context, index) {
                      final group = viewModel.groups[index];
                      return _buildGroupCard(group, width, height, context);
                    },
                  ),
                ),
                SizedBox(height: height * 0.02),

                // Divider
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Divider(color: Colors.grey[300]),
                ),
              ],

              // Employees Section Header
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  children: [
                    Icon(Icons.person, color: primaryLinear1),
                    SizedBox(width: 8),
                    Text(
                      "Employees",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              // Employees List
              Expanded(
                child: viewModel.rooms.isNotEmpty
                    ? ListView.builder(
                        itemCount: viewModel.rooms.length,
                        itemBuilder: (context, index) {
                          final room = viewModel.rooms[index];
                          return MonitorMessageWidget()
                              .monitorEmployeeChatWidget(
                                  width, height, context, room);
                        },
                      )
                    : Center(
                        child: CommonWidgets().italicText(
                            text: "No Employees Found",
                            fontSize: 16,
                            fontweight: FontWeight.w500,
                            color: Colors.black),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGroupCard(
      ChatRoom group, double width, double height, BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.pushNamed(context, '/one_to_one_chat_screen',
                arguments: {"room": group, "role": 'company'});
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Group Avatar
                CircleAvatar(
                  radius: 25,
                  backgroundColor: primaryLinear1.withOpacity(0.1),
                  child: SvgPicture.asset(
                    "assets/svg/hash.svg",
                    color: primaryLinear1,
                  ),
                ),
                const SizedBox(height: 8),

                // Group Name
                CommonWidgets().text(
                    maxLine: 1,
                    text: group.name ?? "Group Chat",
                    fontSize: 12,
                    fontweight: FontWeight.w600,
                    color: Colors.black),

                // Member count
                if (group.participants.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    "${group.participants.length} members",
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
