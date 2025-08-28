import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/repositories/leave_request_repository.dart';

import '../../../common/apptheme.dart';

class AllLeavesWidget {
  Widget LeaveWidget(
    BuildContext context,
    double width,
    double height,
    String date,
    String email,
    String status,
    VoidCallback approveFun,
    VoidCallback rejectFun,
  ) {
    return Column(
      children: [
        Container(
          width: width,
          height: height * 0.1,
          margin: EdgeInsets.only(top: height * 0.03),
          decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [CommonWidgets().shadowBorder()],
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8), topRight: Radius.circular(8))),
          child: Row(
            children: [
              SizedBox(width: width * 0.02),
              Container(
                width: width * 0.6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonWidgets().text(
                      text: "Leave Request",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                      color: Colors.black,
                    ),
                    CommonWidgets().text(
                      text: "Applied at: $date",
                      fontSize: 14,
                      fontweight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    CommonWidgets().text(
                      text: email,
                      fontSize: 14,
                      fontweight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
              Spacer(),
              Container(
                width: width * 0.18,
                height: height * 0.03,
                margin: EdgeInsets.only(right: width * 0.04),
                decoration: BoxDecoration(
                  color: status == "approved"
                      ? Colors.green.withOpacity(0.24)
                      : status == "rejected"
                          ? Colors.red.withOpacity(0.24)
                          : lowColor.withOpacity(0.24),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: CommonWidgets().text(
                    text: status,
                    fontSize: 12,
                    fontweight: FontWeight.w500,
                    color: status == "approved"
                        ? Colors.green
                        : status == "rejected"
                            ? Colors.red
                            : lowColor,
                  ),
                ),
              )
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                status == "approved"
                    ? null
                    : showConfirmationDialog(context, "Approve", approveFun);
              },
              child: Container(
                height: height * 0.05,
                width: width * 0.42,
                decoration: BoxDecoration(
                    color: status == "approved" || status == "rejected"
                        ? Colors.grey.shade400
                        : Colors.green,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8))),
                child: Center(
                  child: CommonWidgets().text(
                      text: "Approve",
                      fontSize: 16,
                      fontweight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                status == "rejected"
                    ? null
                    : showConfirmationDialog(context, "Reject", rejectFun);
              },
              child: Container(
                height: height * 0.05,
                width: width * 0.42,
                decoration: BoxDecoration(
                    color: status == "rejected" || status == "approved"
                        ? Colors.grey.shade400
                        : Colors.red,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8))),
                child: Center(
                  child: CommonWidgets().text(
                      text: "Reject",
                      fontSize: 16,
                      fontweight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }

  void showConfirmationDialog(
      BuildContext context, String status, VoidCallback fun) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Confirmation"),
          content: Text("Are you sure you want to $status?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Dismiss the dialog
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: fun,
              child: Text("Yes"),
            ),
          ],
        );
      },
    );
  }
}
