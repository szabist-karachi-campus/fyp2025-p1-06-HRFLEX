import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/screens/message/message_viewModel.dart';

class MessageWidgets {
  // widget for message screen that have all the people you can message
  Widget messageWidget(double width, double height, BuildContext context,
      MessageViewmodel model, ProfileAll employee) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
      padding: EdgeInsets.only(bottom: height * 0.04),
      child: InkWell(
        onTap: () async {
          final room = await model.createChatRoom(
            selectedIds: [
              GlobalizationEmployee.employee?.id ?? "",
              employee.overview.employee_id,
            ],
            companyId: GlobalizationEmployee.employee?.company_id ?? "",
            creatorId: GlobalizationEmployee.employee?.id ?? "",
            isGroup: false,
            groupName: null,
          );

          if (room != null) {
            Navigator.pushNamed(context, '/one_to_one_chat_screen', arguments: {
              "room": room,
              "role":"employee"
            });
            log("[ROOM ID : ] ${room}");
          }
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
                child: employee.profile.profile_image == null ||
                        employee.profile.profile_image!.isEmpty
                    ? SvgPicture.asset(
                        "assets/svg/square-user.svg",
                      )
                    : CachedNetworkImage(
                        imageUrl: employee.profile.profile_image ?? "",
                        fit: BoxFit.cover,
                      ),
              ),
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
                      text: employee.overview.name,
                      fontSize: 16,
                      fontweight: FontWeight.w600,
                      color: Colors.black,
                      maxLine: 1,
                      // overflow: extOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8),
                  CommonWidgets().text(
                    text: employee.profile.jobTitle,
                    fontSize: 12,
                    fontweight: FontWeight.w400,
                    color: Colors.black,
                    maxLine: 1,
                    // overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
