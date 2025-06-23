import 'dart:developer';
import 'dart:ffi';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/inventory.dart';
import 'package:hrflex/repositories/inventory_repository.dart';
import 'package:hrflex/screens/inventory/create_inventory/create_inventory_widgets.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';

class CreateInventoryViewmodel extends BaseViewModel {
  late CommonWidgets commonWidgets;
  bool isLoading = false;
  int currentQty = 1;
  final int minValue = 1;
  final int maxValue = 100000;
  String? Invid;
  String? Invimg;
  BuildContext context;
  final key = GlobalKey<FormState>();
  final imagePicker = ImagePicker();
  File? finalImage;
  CreateInventoryWidgets createInventoryWidgets = CreateInventoryWidgets();

  TextEditingController itemName = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController serialNumber = TextEditingController();

  List<String> inventoryCategory = [
    "Laptop",
    "Desktop",
    "Monitor",
    "Keyboard",
    "Mouse",
    "Headset",
    "Printer",
    "Scanner",
    "Mobile Phone",
    "Tablet",
    "Projector",
    "Networking Equipment",
    "Furniture",
    "Stationery",
    "Software License",
    "External Hard Drive",
    "Camera",
    "Power Supply",
    "Tools",
    "Other"
  ];
  String selectedinventoryCategory = "Select Inventory's Category";
  CreateInventoryViewmodel(this.context) {
    commonWidgets = CommonWidgets();
  }

  void init(Inventory inventory) {
    Invid = inventory.id;
    currentQty = int.parse(inventory.quantity) ?? 0;
    selectedinventoryCategory = inventory.category;
    itemName.text = inventory.itemName;
    description.text = inventory.description ?? "";
    serialNumber.text = inventory.serialNumber ?? "";
    Invimg = inventory.itemImage;
  }

  void increment() {
    if (currentQty < maxValue) {
      currentQty++;
      notifyListeners();
    }
  }

  void decrement() {
    if (currentQty > minValue) {
      currentQty--;
      notifyListeners();
    }
  }

  void createInventory() async {
    InventoryRepository inventoryRepository = InventoryRepository();
    try {
      isLoading = true;
      notifyListeners();
      await inventoryRepository
          .uploadImage(
        GlobalizationEmployee.employee?.id ?? "",
        finalImage!,
      )
          .then(
        (value) async {
          if (value[0] == true) {
            Inventory inventory = Inventory(
                itemName: itemName.text,
                itemImage: value[1],
                description: description.text,
                category: selectedinventoryCategory,
                quantity: currentQty.toString(),
                serialNumber: serialNumber.text ?? "",
                purchaseDate: DateTime.now(),
                addedBy: GlobalizationEmployee.employee?.id ?? "",
                companyId: GlobalizationEmployee.employee?.company_id ?? "");

            log("[Inventory Create] ${inventory.toJson().toString()}");

            await inventoryRepository.createInventory(inventory).then(
              (value) {
                if (value[0] == true) {
                  commonWidgets.successSnackBar("Inventory Created!", context);
                  itemName.text = "";
                  description.text = "";
                  selectedinventoryCategory = "Select Inventory's Category";
                  currentQty = 1;
                  serialNumber.text = "";
                  finalImage = null;
                } else if (value[0] == false) {
                  commonWidgets.snackBar(value[1], context);
                } else {
                  commonWidgets.snackBar("Something went wrong!", context);
                }
                isLoading = false;
                notifyListeners();
              },
            );
          } else if (value[0] == false) {
            commonWidgets.snackBar(value[1], context);
          } else {
            commonWidgets.snackBar("Something went wrong!", context);
          }
          isLoading = false;
          notifyListeners();
        },
      );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      commonWidgets.snackBar("Server Error", context);
    }
  }

  void updateInventory() async {
    InventoryRepository inventoryRepository = InventoryRepository();
    try {
      finalImage != null
          ? await inventoryRepository
              .uploadImage(
              GlobalizationEmployee.employee?.id ?? "",
              finalImage!,
            )
              .then(
              (value) async {
                if (value[0] == true) {
                  Inventory inventory = Inventory(
                      itemName: itemName.text,
                      itemImage: value[1],
                      description: description.text,
                      category: selectedinventoryCategory,
                      quantity: currentQty.toString(),
                      serialNumber: serialNumber.text ?? "",
                      purchaseDate: DateTime.now(),
                      addedBy: GlobalizationEmployee.employee?.id ?? "",
                      companyId:
                          GlobalizationEmployee.employee?.company_id ?? "");

                  await inventoryRepository
                      .updateInventoryItem(
                          GlobalizationEmployee.employee?.id ?? "",
                          Invid ?? "",
                          inventory)
                      .then(
                    (value) {
                      if (value[0] == true) {
                        commonWidgets.successSnackBar(
                            "Inventory updated!", context);
                      }
                    },
                  );
                }
              },
            )
          : await inventoryRepository
              .updateInventoryItem(
              GlobalizationEmployee.employee!.id ?? "",
              Invid ?? "",
              Inventory(
                  itemName: itemName.text,
                  description: description.text,
                  itemImage: Invimg,
                  category: selectedinventoryCategory,
                  quantity: currentQty.toString(),
                  serialNumber: serialNumber.text ?? "",
                  purchaseDate: DateTime.now(),
                  addedBy: GlobalizationEmployee.employee?.id ?? "",
                  companyId: GlobalizationEmployee.employee?.company_id ?? ""),
            )
              .then(
              (value) {
                if (value[0] == true) {
                  commonWidgets.successSnackBar("Inventory updated!", context);
                  Navigator.pop(context);
                  Navigator.pop(context, true);
                  notifyListeners();
                }
              },
            );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      commonWidgets.snackBar("Server Error", context);
    }
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Field can not be empty';
    } else if (value.trim().length < 2) {
      return 'Must be at least 2 characters';
    }
    return null;
  }

  // Function to crop the image
  Future<File?> _cropImage(File imageFile) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop',
          toolbarColor: Colors.blue,
          toolbarWidgetColor: Colors.white,
          activeControlsWidgetColor: Colors.blue,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: 'Crop',
          aspectRatioLockEnabled: true,
          hidesNavigationBar: true,
        ),
      ],
    );

    if (croppedFile != null) {
      return File(croppedFile.path);
    }
    return null;
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedImage = await imagePicker.pickImage(
        preferredCameraDevice: CameraDevice.front, source: source);

    if (pickedImage != null) {
      File? croppedImage = await _cropImage(File(pickedImage.path));
      finalImage = croppedImage;
      notifyListeners();
    }
  }
}
