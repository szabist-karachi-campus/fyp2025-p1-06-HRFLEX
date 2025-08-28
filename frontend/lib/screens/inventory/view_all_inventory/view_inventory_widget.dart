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
    VoidCallback? onTap,
  }) {
    // Helper function to get status color
    Color getStatusColor(String status) {
      switch (status.toLowerCase()) {
        case "assigned":
          return Colors.orange;
        case "available":
          return Colors.green;
        case "maintenance":
          return Colors.red;
        case "out_of_stock":
          return Colors.grey;
        default:
          return Colors.blue;
      }
    }

    // Helper function to get status background color
    Color getStatusBackgroundColor(String status) {
      return getStatusColor(status).withOpacity(0.1);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.04,
        ),
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 4,
              offset: const Offset(0, 2),
              spreadRadius: 0,
            ),
          ],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.grey.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: EdgeInsets.all(width * 0.04),
                child: Row(
                  children: [
                    // Image/Icon Container
                    Container(
                      height: height * 0.08,
                      width: height * 0.08,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.grey.shade50,
                            Colors.grey.shade100,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.15),
                          width: 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Padding(
                          padding: EdgeInsets.all(height * 0.015),
                          child: imgUrl.isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: imgUrl,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Center(
                                    child: SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => Icon(
                                    Icons.inventory_2_outlined,
                                    color: Colors.grey.shade400,
                                    size: 24,
                                  ),
                                )
                              : svg.isNotEmpty
                                  ? SvgPicture.asset(
                                      "assets/svg/inventory_category/$svg.svg",
                                      fit: BoxFit.contain,
                                    )
                                  : Icon(
                                      Icons.inventory_2_outlined,
                                      color: Colors.grey.shade400,
                                      size: 24,
                                    ),
                        ),
                      ),
                    ),

                    SizedBox(width: width * 0.04),

                    // Content Section
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Title
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: MediaQuery.maybeTextScalerOf(context)
                                      ?.scale(16) ??
                                  16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                              letterSpacing: -0.2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),

                          SizedBox(height: height * 0.005),

                          // Description
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: MediaQuery.maybeTextScalerOf(context)
                                      ?.scale(13) ??
                                  13,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade600,
                              height: 1.2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),

                          SizedBox(height: height * 0.008),

                          // Quantity and Status Row
                          Row(
                            children: [
                              // Quantity
                              Expanded(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.inventory_outlined,
                                      size: 14,
                                      color: Colors.grey.shade500,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      "Qty: ",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    Text(
                                      qty,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Status Badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: getStatusBackgroundColor(status),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color:
                                        getStatusColor(status).withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: getStatusColor(status),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      status.toLowerCase() == "out_of_stock"
                                          ? "Out of Stock"
                                          : status
                                                  .substring(0, 1)
                                                  .toUpperCase() +
                                              status.substring(1).toLowerCase(),
                                      style: TextStyle(
                                        fontSize: MediaQuery.maybeTextScalerOf(
                                                    context)
                                                ?.scale(11) ??
                                            11,
                                        fontWeight: FontWeight.w600,
                                        color: getStatusColor(status),
                                        letterSpacing: 0.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Arrow indicator (optional)
                    if (onTap != null)
                      Container(
                        padding: const EdgeInsets.all(4),
                        child: Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.grey.shade400,
                          size: 20,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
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
