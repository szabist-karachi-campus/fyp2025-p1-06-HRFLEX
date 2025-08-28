import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/local_notification.dart';
import 'package:intl/intl.dart';

class NotificationWidget {
  String formatDate(String isoDate) {
    final dateTime =
        DateTime.parse(isoDate).toLocal(); // Convert from UTC to local time
    final formatted = DateFormat('dd MMM, yyyy | hh:mm a').format(dateTime);
    return formatted;
  }

  Widget notificationWidget(BuildContext context, double height, double width,
      LocalNotification notif) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: height * 0.01),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade100,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            offset: const Offset(0, 2),
            blurRadius: 10,
            spreadRadius: 0,
          )
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(height * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row with icon, title, and badge
            Row(
              children: [
                // Icon container with modern design
                Container(
                  height: height * 0.05,
                  width: height * 0.05,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(27, 172, 75, 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      notif.roomId != ""
                          ? "assets/svg/Message.svg"
                          : "assets/svg/notification.svg",
                      height: height * 0.025,
                      colorFilter: const ColorFilter.mode(
                        Color.fromRGBO(27, 172, 75, 1),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: width * 0.035),

                // Title and timestamp
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notif.title,
                        style: TextStyle(
                          fontFamily: "Urbanist",
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      SizedBox(height: height * 0.003),
                      Text(
                        formatDate(notif.timestamp.toIso8601String()),
                        style: TextStyle(
                          fontFamily: "Urbanist",
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),

                // New badge
                notif.isRead == false
                    ? Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.025,
                          vertical: height * 0.005,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              primaryLinear1,
                              primaryLinear1.withOpacity(0.8)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "NEW",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Urbanist",
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                        ),
                      )
                    : Container(),
              ],
            ),

            SizedBox(height: height * 0.01),

            // Description with better spacing
            Padding(
              padding: EdgeInsets.only(left: height * 0.065),
              child: CommonWidgets().text(
                  text: notif.body,
                  fontSize: 14,
                  fontweight: FontWeight.w400,
                  color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
