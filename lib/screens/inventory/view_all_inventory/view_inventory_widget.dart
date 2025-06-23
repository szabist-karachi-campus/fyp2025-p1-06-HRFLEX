import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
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
                    ? CachedNetworkImage(
                        imageUrl: imgUrl,
                        placeholder: (context, url) {
                          return const CircularProgressIndicator(
                            backgroundColor: Colors.black,
                            strokeWidth: 2,
                          );
                        },
                      )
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
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(
                              color: status == "assigned"
                                  ? Colors.red.shade200
                                  : Colors.green.shade200,
                              borderRadius: BorderRadius.circular(10)),
                          child: commonWidgets.text(
                              text: status,
                              fontSize: MediaQuery.maybeTextScalerOf(context)
                                      ?.scale(12) ??
                                  12,
                              fontweight: FontWeight.w500,
                              color: status == "assigned"
                                  ? Colors.red
                                  : Colors.green),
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

  Widget longPressCards(
      double width, String title, String svg, IconData icon, VoidCallback fun) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: width * 0.06),
      onTap: fun,
      leading: svg == ""
          ? Icon(icon)
          : SvgPicture.asset(
              "assets/svg/$svg.svg",
              color: Colors.black,
            ),
      title: commonWidgets.text(
          text: title,
          fontSize: 16,
          fontweight: FontWeight.w600,
          color: Colors.black),
      trailing: const Icon(Icons.arrow_forward_ios),
    );
  }

  void showChangeStatusDialog({
    required BuildContext context,
    required String currentStatus,
    required Function(String selectedStatus, String note) onStatusSelected,
  }) {
    final List<String> statuses = [
      "available",
      "damaged",
      "disposed",
      "lost",
    ];

    String selected = currentStatus;
    final TextEditingController noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: MediaQuery.of(context)
                    .viewInsets, // Handles keyboard overlap
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Change Inventory Status",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...statuses.map((status) {
                          return ListTile(
                            title: Text(
                                status[0].toUpperCase() + status.substring(1)),
                            trailing: selected == status
                                ? const Icon(Icons.check_circle,
                                    color: primaryLinear2)
                                : const Icon(Icons.circle_outlined),
                            onTap: () {
                              setState(() {
                                selected = status;
                              });
                            },
                          );
                        }).toList(),
                        const SizedBox(height: 12),
                        CommonWidgets().Input(
                          icon: "",
                          height: 40,
                          width: double.infinity,
                          fun: (p0) {},
                          controller: noteController,
                          hintText: "Note",
                          keyboardType: TextInputType.name,
                          verticalPadding: 2,
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40.0),
                          child: CommonWidgets().PrimaryButton(
                            40,
                            0,
                            "Confirm",
                            primaryLinear2,
                            Colors.white,
                            () {
                              Navigator.pop(context);
                              onStatusSelected(selected, noteController.text);
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    ).then(
      (value) {
        noteController.dispose();
      },
    );
  }
}
