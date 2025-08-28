import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/local_notification.dart';
import 'package:hrflex/screens/notification/notificaiton_viewModel.dart';
import 'package:hrflex/screens/notification/notification_widget.dart';
import 'package:stacked/stacked.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;

    return ViewModelBuilder<NotificaitonViewmodel>.reactive(
      viewModelBuilder: () => NotificaitonViewmodel(),
      onViewModelReady: (model) => model.onInit(),
      builder: (context, model, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size(width, appBarHeight),
            child: CommonWidgets().shadowAppBar(context, "Notifications"),
          ),
          body: StreamBuilder<List<LocalNotification>>(
            stream: model.notificationService.notificationsStream,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final notifications = snapshot.data ?? [];

              if (notifications.isEmpty) {
                return const Center(child: Text("No notifications available"));
              }

              return ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final notif = notifications[index];
                  return NotificationWidget()
                      .notificationWidget(context, height, width, notif);
                },
              );
            },
          ),
        );
      },
    );
  }
}
