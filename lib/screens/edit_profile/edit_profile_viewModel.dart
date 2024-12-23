import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class EditProfileViewmodel extends BaseViewModel {
  String? birthday;
  String gender = "male";
  File? image;
  final imagePicker = ImagePicker();
  TextEditingController skillController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController jobTitleController = TextEditingController();
  TextEditingController jobDescriptionController = TextEditingController();

  List<String> skills = [
    'CSS',
    'HTML',
    'Developer',
    'Flutter',
    'Figma',
    'Developer',
    'Flutter',
    'Figma',
    'GitHub',
    ""
  ];

  void removeSkills(int index) {
    log(skills[index]);
    skills.removeAt(index);
    notifyListeners();
  }

  Future<void> selectBirthDateDate(BuildContext context) async {
    DateTime? _picketDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (_picketDate != null) {
      var format = DateFormat("dd-MM-yyyy");
      birthday = format.format(_picketDate);
      notifyListeners();
    }
    ;
  }

  // Function to crop the image
  Future<File?> _cropImage(File imageFile) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      uiSettings: [
        AndroidUiSettings(
          cropStyle: CropStyle.circle,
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

  Future<void> pickImage() async {
    final pickedImage = await imagePicker.pickImage(
        preferredCameraDevice: CameraDevice.front, source: ImageSource.gallery);

    if (pickedImage != null) {
      File? croppedImage = await _cropImage(File(pickedImage.path));
      if (croppedImage != null) {
        image = croppedImage;
        notifyListeners();
      }
    }
  }

  void addskillFun(BuildContext context) {
    skills.insert(0, skillController.text);
    Navigator.pop(context);
    notifyListeners();
  }
}
