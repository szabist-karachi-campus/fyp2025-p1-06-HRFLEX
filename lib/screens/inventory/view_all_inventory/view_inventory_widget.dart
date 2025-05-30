import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';

class ViewInventoryWidget {
  CommonWidgets commonWidgets = CommonWidgets();
  Widget InventoryItemCard({
    required BuildContext context,
    required double height,
    required double width,
    required String title,
    required String description,
    required String qty,
    required String status,
    String imgUrl = "",
    String svg = "",
  }) {
    return Container(
      margin: EdgeInsets.symmetric(
          vertical: height * 0.02, horizontal: width * 0.06),
      width: width,
      height: height * 0.11,
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [commonWidgets.shadowBorder()],
          borderRadius: const BorderRadius.all(Radius.circular(16))),
      child: Row(
        children: [
          Container(
            height: height * 0.08,
            width: width * 0.2,
            margin: EdgeInsets.symmetric(
                vertical: height * 0.01, horizontal: width * 0.02),
            decoration: BoxDecoration(
                boxShadow: [commonWidgets.shadowBorder()],
                color: Colors.white,
                borderRadius: const BorderRadius.all(Radius.circular(16))),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(height * 0.01),
                child: imgUrl != null && imgUrl != ""
                    ? Image.network(imgUrl)
                    : SvgPicture.asset(
                        "assets/svg/inventory_category/$svg.svg",
                      ),
              ),
            ),
          ),
          Center(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: height * 0.01),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    child: commonWidgets.text(
                        text: title,
                        fontSize:
                            MediaQuery.maybeTextScalerOf(context)?.scale(16) ??
                                16,
                        fontweight: FontWeight.w600,
                        color: Colors.black),
                  ),
                  commonWidgets.text(
                      text: description,
                      fontSize: 12,
                      fontweight: FontWeight.w500,
                      color: Colors.black),
                  Container(
                    width: width * 0.6,
                    child: Row(
                      children: [
                        Row(
                          children: [
                            commonWidgets.text(
                                text: "Qty: ",
                                fontSize: 12,
                                fontweight: FontWeight.w500,
                                color: Colors.grey),
                            commonWidgets.text(
                                text: "$qty",
                                fontSize: 12,
                                fontweight: FontWeight.w600,
                                color: Colors.black),
                          ],
                        ),
                        Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(
                              color: Colors.green.shade200,
                              borderRadius: BorderRadius.circular(10)),
                          child: commonWidgets.text(
                              text: status,
                              fontSize: MediaQuery.maybeTextScalerOf(context)
                                      ?.scale(12) ??
                                  12,
                              fontweight: FontWeight.w500,
                              color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
