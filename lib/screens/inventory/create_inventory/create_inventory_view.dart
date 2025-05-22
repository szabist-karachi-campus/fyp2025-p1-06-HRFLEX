import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inventory/create_inventory/create_inventory_viewModel.dart';
import 'package:hrflex/screens/inventory/create_inventory/create_inventory_widgets.dart';
import 'package:stacked/stacked.dart';

class CreateInventoryView extends StatelessWidget {
  const CreateInventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    double paddingHeight = MediaQuery.of(context).padding.top;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => CreateInventoryViewmodel(context),
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child: CommonWidgets().shadowAppBar(context, "Inventory Create")),
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Form(
                  key: viewModel.key,
                  child: Column(
                    children: [
                      SizedBox(height: height * 0.01),
                      viewModel.commonWidgets.Input(
                          icon: "",
                          height: height,
                          width: width,
                          fun: viewModel.validateName,
                          controller: viewModel.itemName,
                          hintText: "Item Name",
                          keyboardType: TextInputType.name,
                          verticalPadding: height * 0.02),
                      SizedBox(height: height * 0.02),
                      viewModel.commonWidgets.bottomSheetTextWidget(
                        context,
                        height,
                        width,
                        "Select Category",
                        viewModel.inventoryCategory,
                        viewModel.selectedinventoryCategory,
                        (option) {
                          viewModel.selectedinventoryCategory = option;
                          Navigator.pop(context);
                          viewModel.notifyListeners();
                          log(option);
                        },
                      ),
                      SizedBox(height: height * 0.02),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonWidgets().text(
                                text: "Quantity",
                                fontSize: 14,
                                fontweight: FontWeight.w700,
                                color: Colors.black),
                            SizedBox(height: height * 0.005),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                CreateInventoryWidgets().quantityButton(
                                  height,
                                  width,
                                  Icons.remove,
                                  () => viewModel.decrement(),
                                ),
                                Container(
                                  width: width * 0.3,
                                  height: height * 0.065,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.grey.shade200),
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(16)),
                                  child: Center(
                                    child: Text(
                                      viewModel.currentQty.toString(),
                                      style: TextStyle(
                                          fontSize: (height * width) * 0.00006,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                                CreateInventoryWidgets().quantityButton(
                                  height,
                                  width,
                                  Icons.add,
                                  () => viewModel.increment(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      viewModel.commonWidgets.Input(
                          icon: "",
                          height: height,
                          width: width,
                          fun: viewModel.validateName,
                          controller: viewModel.description,
                          hintText: "Description",
                          keyboardType: TextInputType.name,
                          verticalPadding: height * 0.02),
                      SizedBox(height: height * 0.02),
                      viewModel.commonWidgets.Input(
                          icon: "",
                          height: height,
                          width: width,
                          fun: (p0) {},
                          controller: viewModel.serialNumber,
                          hintText: "Serial Number",
                          keyboardType: TextInputType.name,
                          verticalPadding: height * 0.02),
                    ],
                  ),
                )
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.only(bottom: height * 0.02),
            child: CommonWidgets().PrimaryButton(
              height * 0.075,
              width,
              "Create",
              primaryLinear2,
              Colors.white,
              () {
                final isvalidated = viewModel.key.currentState!.validate();
                if (isvalidated) {
                  if (viewModel.selectedinventoryCategory ==
                      "Select Inventory's Category") {
                    viewModel.commonWidgets
                        .snackBar("Select an Category", context);
                  } else {
                    viewModel.createInventory();
                  }
                }
              },
            ),
          ),
        );
      },
    );
  }
}
