import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class EditProfileViewmodel extends BaseViewModel {
  String? startingDate;
  String gender = "male";
  File? image;
  final imagePicker = ImagePicker();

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

  Future<void> selectDate(BuildContext context) async {
    DateTime? _picketDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (_picketDate != null) {
      var format = DateFormat("dd-MM-yyyy");
      startingDate = format.format(_picketDate);
      notifyListeners();
    }
    ;
  }

  void removeSkills(int index) {
    log(skills[index]);
    skills.removeAt(index);
    notifyListeners();
  }

  // Function to crop the image
  Future<File?> _cropImage(File imageFile) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      // aspectRatio: CropAspectRatio(ratioX: ratioX, ratioY: ratioY)
      // aspectRatioPresets: [
      //   CropAspectRatioPreset.square,
      //   CropAspectRatioPreset.ratio4x3,
      //   CropAspectRatioPreset.original,
      //   CropAspectRatioPreset.ratio16x9,
      // ],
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
}
