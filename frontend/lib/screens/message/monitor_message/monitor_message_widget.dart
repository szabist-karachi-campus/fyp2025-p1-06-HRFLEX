import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/chat_room.dart';

class MonitorMessageWidget {
  Widget monitorEmployeeChatWidget(
      double width, double height, BuildContext context, ChatRoom room) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
      padding: EdgeInsets.only(bottom: height * 0.04),
      child: InkWell(
        onTap: () async {
          // final room = await model.createChatRoom(
          //   selectedIds: [
          //     GlobalizationEmployee.employee?.id ?? "",
          //     employee.overview.employee_id,
          //   ],
          //   companyId: GlobalizationEmployee.employee?.company_id ?? "",
          //   creatorId: GlobalizationEmployee.employee?.id ?? "",
          //   isGroup: false,
          //   groupName: null,
          // );

          Navigator.pushNamed(context, '/one_to_one_chat_screen',
              arguments: {"room": room, "role": "company"});
          //   log("[ROOM ID : ] ${room}");
          // }
        },
        child: Row(
          children: [
            // Profile image or SVG
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                  padding: EdgeInsets.all(0),
                  height: height * 0.05,
                  width: height * 0.05,
                  // color: const Color(0xFFE0E0E0), // fallback background
                  child: SvgPicture.asset(
                    "assets/svg/square-user.svg",
                  )),
            ),

            SizedBox(width: width * 0.025),

            // Name and Job title
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 1,
                    child: CommonWidgets().text(
                      text: room.name ?? "Unknown",
                      fontSize: 16,
                      fontweight: FontWeight.w600,
                      color: Colors.black,
                      maxLine: 1,
                      // overflow: extOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
