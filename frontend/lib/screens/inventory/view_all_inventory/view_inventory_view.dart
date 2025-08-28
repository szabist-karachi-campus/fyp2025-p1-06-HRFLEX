import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inventory/inventory_history/inventory_history_view.dart';
import 'package:hrflex/screens/inventory/view_all_inventory/view_inventory_viewModel.dart';
import 'package:stacked/stacked.dart';

class ViewInventoryView extends StatelessWidget {
  String role;
  ViewInventoryView({required this.role, super.key});

  @override
  Widget build(BuildContext context) {
    log("[VIew Inventory role] $role");
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    double paddingHeight = MediaQuery.of(context).padding.top;
    CommonWidgets commonWidgets = CommonWidgets();
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewInventoryViewmodel(context),
      onViewModelReady: (viewModel) => viewModel.init(),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  backgroundColor: Colors.white,
                  elevation: 15,
                  shadowColor: Colors.grey.withOpacity(0.1),
                  surfaceTintColor: Colors.white,
                  leading: IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.black,
                    ),
                  ),
                  title: const Text(
                    "Inventory",
                    style: TextStyle(
                        color: primaryLinear2,
                        fontFamily: "Urbanist",
                        fontWeight: FontWeight.w700,
                        fontSize: 24),
                  ),
                  actions: [
                    role == "company" || role == "hr"
                        ? Container()
                        : Container(
                            margin: const EdgeInsets.only(right: 10),
                            height: appBarHeight * 0.7,
                            decoration: BoxDecoration(
                                color: primaryBtnColor,
                                borderRadius: BorderRadius.circular(12)),
                            child: InkWell(
                              onTap: () async {
                                final result = await Navigator.pushNamed(
                                    context, '/create_inventory',
                                    arguments: {'inventory': null});

                                if (result == true) {
                                  await viewModel.getAllInventoryItem();
                                }
                              },
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 10),
                                  child: commonWidgets.text(
                                      text: "Add Inventory",
                                      fontSize: 12,
                                      fontweight: FontWeight.w600,
                                      color: Colors.white),
                                ),
                              ),
                            ),
                          )
                  ],
                ),
                body: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 10),
                      padding: EdgeInsets.only(left: width * 0.06),
                      height: 30,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: viewModel.inventoryCategory.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              viewModel.selectedChoice =
                                  viewModel.inventoryCategory[index];
                              viewModel.notifyListeners();

                              viewModel.currList = viewModel
                                  .categoryMap[viewModel.selectedChoice]!;
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              margin: const EdgeInsets.only(left: 10),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border:
                                    Border.all(color: primaryLinear2, width: 2),
                                color: viewModel.selectedChoice ==
                                        viewModel.inventoryCategory[index]
                                    ? primaryLinear2
                                    : Colors.white,
                              ),
                              child: Center(
                                child: Text(
                                  viewModel.inventoryCategory[index],
                                  style: TextStyle(
                                      color: viewModel.selectedChoice ==
                                              viewModel.inventoryCategory[index]
                                          ? Colors.white
                                          : primaryLinear2,
                                      fontFamily: "Urbanist",
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: viewModel.selectedChoice == "All"
                            ? viewModel.allinventories.length
                            : viewModel.currList.length,
                        itemBuilder: (context, index) {
                          final inventory = viewModel.selectedChoice == "All"
                              ? viewModel.allinventories[index]
                              : viewModel.currList[index];

                          if (inventory.itemImage == "" ||
                              inventory.itemImage == null) {
                            viewModel.currSVG =
                                viewModel.getSvg(inventory.category);
                          }
                          return GestureDetector(
                            onTap: () {},
                            onLongPress: () {
                              showModalBottomSheet(
                                context: context,
                                builder: (context) {
                                  return IntrinsicHeight(
                                    child: Container(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(height: height * 0.02),
                                          viewModel.viewInventoryWidget!
                                              .longPressCards(
                                            width,
                                            "Assign Product",
                                            "userProfile",
                                            Icons.abc,
                                            () async {
                                              await viewModel.getProfile().then(
                                                (value) {
                                                  if (inventory.assignedTo !=
                                                      null) {
                                                    try {
                                                      viewModel.selectedUser =
                                                          viewModel.profileAll
                                                              .firstWhere(
                                                        (user) =>
                                                            user.overview
                                                                .employee_id ==
                                                            inventory
                                                                .assignedTo,
                                                      );

                                                      // Set selection state in the list
                                                      for (var user in viewModel
                                                          .profileAll) {
                                                        user.isSelected = user
                                                                .overview
                                                                .employee_id ==
                                                            inventory
                                                                .assignedTo;
                                                      }

                                                      viewModel
                                                          .notifyListeners();
                                                    } catch (e) {
                                                      // Optional: handle if no matching user is found
                                                      viewModel.selectedUser =
                                                          null;
                                                    }
                                                  }
                                                  if (value == true) {
                                                    showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return Dialog(
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          child:
                                                              StatefulBuilder(
                                                            builder: (context,
                                                                setState) {
                                                              return Container(
                                                                height: height *
                                                                    0.7,
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        12),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Colors
                                                                      .white,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              12),
                                                                ),
                                                                child: Column(
                                                                  children: [
                                                                    Expanded(
                                                                      child: ListView
                                                                          .builder(
                                                                        itemCount: viewModel
                                                                            .profileAll
                                                                            .length,
                                                                        itemBuilder:
                                                                            (context,
                                                                                index) {
                                                                          final user =
                                                                              viewModel.profileAll[index];
                                                                          return ListTile(
                                                                            onTap:
                                                                                () {
                                                                              setState(() {
                                                                                setState(() {
                                                                                  for (var u in viewModel.profileAll) {
                                                                                    u.isSelected = false; // Deselect all users
                                                                                  }
                                                                                  user.isSelected = true; // Select only the tapped user
                                                                                });
                                                                              });
                                                                            },
                                                                            leading:
                                                                                Container(
                                                                              height: height * 0.06,
                                                                              width: height * 0.06,
                                                                              decoration: BoxDecoration(
                                                                                shape: BoxShape.circle,
                                                                                color: Colors.grey.shade300,
                                                                              ),
                                                                              child: ClipOval(
                                                                                child: user.profile.profile_image == "" ? SvgPicture.asset("assets/svg/profileImg.svg") : Image.network(user.profile.profile_image!),
                                                                              ),
                                                                            ),
                                                                            title:
                                                                                commonWidgets.text(
                                                                              text: user.overview.name,
                                                                              fontSize: 16,
                                                                              fontweight: FontWeight.w600,
                                                                              color: Colors.black,
                                                                            ),
                                                                            subtitle:
                                                                                commonWidgets.text(
                                                                              text: user.profile.jobTitle,
                                                                              fontSize: 14,
                                                                              fontweight: FontWeight.w500,
                                                                              color: Colors.grey.shade600,
                                                                            ),
                                                                            trailing:
                                                                                Icon(
                                                                              user.isSelected == true ? Icons.check_circle : Icons.check_circle_outline,
                                                                              color: user.isSelected == true ? primaryLinear2 : Colors.grey.shade500,
                                                                            ),
                                                                          );
                                                                        },
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                        height: height *
                                                                            0.02),
                                                                    commonWidgets
                                                                        .PrimaryButton(
                                                                      height *
                                                                          0.05,
                                                                      width,
                                                                      "Assign",
                                                                      primaryLinear2,
                                                                      Colors
                                                                          .white,
                                                                      () {
                                                                        viewModel
                                                                            .getAllSelectedUsers(inventory.id!);
                                                                      },
                                                                    ),
                                                                    SizedBox(
                                                                        height: height *
                                                                            0.02),
                                                                  ],
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  }
                                                },
                                              );
                                            },
                                          ),
                                          SizedBox(height: height * 0.02),
                                          viewModel.viewInventoryWidget!
                                              .longPressCards(
                                            width,
                                            "Change Status",
                                            "",
                                            Icons.add_circle_outline,
                                            () {
                                              viewModel.viewInventoryWidget!
                                                  .showChangeStatusDialog(
                                                context: context,
                                                currentStatus:
                                                    inventory.status ??
                                                        "avaible",
                                                onStatusSelected:
                                                    (selectedStatus, note) {
                                                  log(selectedStatus);
                                                  viewModel
                                                      .updateInventoryItemStatus(
                                                          id: inventory.id!,
                                                          status:
                                                              selectedStatus,
                                                          reason: note.isEmpty
                                                              ? ""
                                                              : note,
                                                          context: context);
                                                },
                                              );
                                            },
                                          ),
                                          SizedBox(height: height * 0.02),
                                          viewModel.viewInventoryWidget!
                                              .longPressCards(
                                            width,
                                            "View History",
                                            "",
                                            Icons.history,
                                            () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      InventoryHistoryView(
                                                          inventory.id ?? ""),
                                                ),
                                              );
                                            },
                                          ),
                                          SizedBox(height: height * 0.02),
                                          viewModel.viewInventoryWidget!
                                              .longPressCards(
                                            width,
                                            "Delete Product",
                                            "",
                                            Icons.delete_outline,
                                            () {
                                              Navigator.pop(context);
                                              showDialog(
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    return AlertDialog(
                                                      backgroundColor:
                                                          Colors.white,
                                                      title: const Text(
                                                          "Delete Confirmation"),
                                                      content: const Text(
                                                          "Are you sure you want to delete this Product?"),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () {
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                          },
                                                          child: const Text(
                                                              "Cancel"),
                                                        ),
                                                        ElevatedButton(
                                                          onPressed: () {
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                            viewModel.onDelete(
                                                                inventory.id ??
                                                                    "");
                                                          },
                                                          child: const Text(
                                                              "Delete"),
                                                        ),
                                                      ],
                                                    );
                                                  });
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            child: InkWell(
                              onTap: () => Navigator.pushNamed(
                                  context, '/create_inventory',
                                  arguments: {'inventory': inventory}).then(
                                (value) {
                                  viewModel.getAllInventoryItem();
                                },
                              ),
                              child: viewModel.viewInventoryWidget
                                  ?.InventoryItemCard(
                                      context: context,
                                      height: height,
                                      width: width,
                                      title: inventory.itemName,
                                      description: inventory.description ?? "",
                                      qty: inventory.quantity,
                                      status: inventory.status ?? "avaible",
                                      imgUrl: inventory.itemImage ?? "",
                                      svg: viewModel.currSVG),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                )),
            viewModel.isLoading == true
                ? viewModel.commonWidgets.loadingAnimation(height, width)
                : Container(),
          ],
        );
      },
    );
  }
}
