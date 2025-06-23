import 'dart:developer';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/inventory.dart';
import 'package:hrflex/screens/inventory/create_inventory/create_inventory_viewModel.dart';
import 'package:hrflex/screens/inventory/create_inventory/create_inventory_widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';

class CreateInventoryView extends StatelessWidget {
  Inventory? inventory;
  CreateInventoryView(this.inventory, {super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    double paddingHeight = MediaQuery.of(context).padding.top;

    return ViewModelBuilder.reactive(
      viewModelBuilder: () => CreateInventoryViewmodel(context),
      onViewModelReady: (viewModel) =>
          inventory != null ? viewModel.init(inventory!) : SizedBox(),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              appBar: PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: CommonWidgets().shadowAppBar(
                      context,
                      inventory != null
                          ? inventory?.itemName ?? "Product"
                          : "Create Inventory")),
              backgroundColor: Colors.white,
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12)),
                              height: height * 0.2,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  viewModel.createInventoryWidgets.pickerWidget(
                                    "camera",
                                    () {
                                      viewModel.pickImage(ImageSource.camera);
                                    },
                                  ),
                                  SizedBox(width: width * 0.1),
                                  viewModel.createInventoryWidgets.pickerWidget(
                                    "gallery",
                                    () {
                                      viewModel.pickImage(ImageSource.camera);
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        height: 200,
                        width: 200,
                        margin: const EdgeInsets.symmetric(vertical: 15),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [viewModel.commonWidgets.shadowBorder()],
                            color: Colors.white),
                        child: inventory != null
                            ? Image.network(inventory?.itemImage ?? "")
                            : viewModel.finalImage != null
                                ? Image.file(viewModel.finalImage!)
                                : DottedBorder(
                                    radius: const Radius.circular(20),
                                    padding: EdgeInsets.all(height * 0.08),
                                    borderType: BorderType.RRect,
                                    dashPattern: [10, 5],
                                    strokeWidth: 2,
                                    child: SvgPicture.asset(
                                      "assets/svg/upload-image.svg",
                                      height: 60,
                                    )),
                      ),
                    ),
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
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.06),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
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
                                          borderRadius:
                                              BorderRadius.circular(16)),
                                      child: Center(
                                        child: Text(
                                          viewModel.currentQty.toString(),
                                          style: TextStyle(
                                              fontSize:
                                                  (height * width) * 0.00006,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ),
                                    viewModel.createInventoryWidgets
                                        .quantityButton(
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
                  inventory != null ? "Update" : "Create",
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
                        inventory != null
                            ? viewModel.updateInventory()
                            : viewModel.createInventory();
                      }
                    }
                  },
                ),
              ),
            ),
            viewModel.isLoading == true
                ? viewModel.commonWidgets.loadingAnimation(height, width)
                : Container(),
          ],
        );
      },
    );
  }
}
