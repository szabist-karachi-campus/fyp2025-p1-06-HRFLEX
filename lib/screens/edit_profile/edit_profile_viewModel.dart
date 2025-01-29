import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/education.dart';
import 'package:hrflex/models/experience.dart';
import 'package:hrflex/models/overview.dart';
import 'package:hrflex/models/profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/models/work_experience.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class EditProfileViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  String? birthday;
  String gender = "male";
  File? image;
  final imagePicker = ImagePicker();
  bool isLoading = false;
  String Imgurl = "";
  bool imageLoading = false;
  TextEditingController skillController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailAddress = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController jobTitleController = TextEditingController();
  TextEditingController jobDescriptionController = TextEditingController();

  EditProfileViewmodel() {
    nameController.text = GlobalizationProfile.Empprofile!.overview!.name!;
    phoneController.text = GlobalizationProfile.Empprofile!.overview!.phoneNo!;
    emailAddress.text = GlobalizationProfile.Empprofile!.overview!.email!;
    addressController.text = GlobalizationProfile.Empprofile!.overview!.address!;
    jobTitleController.text =
        GlobalizationProfile.Empprofile!.profile!.jobTitle!;
    jobDescriptionController.text =
        GlobalizationProfile.Empprofile!.profile!.jobDescription!;
    Imgurl = GlobalizationProfile.Empprofile!.profile!.profile_image!;
  }

  List<String> skills = [""];
  List<Education> education = [];
  List<WorkExperience> expreience = [];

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

  Future<void> pickImage(BuildContext context) async {
    try {
      final pickedImage = await imagePicker.pickImage(
          preferredCameraDevice: CameraDevice.front,
          source: ImageSource.gallery);

      if (pickedImage != null) {
        imageLoading = true;
        notifyListeners();
        File? croppedImage = await _cropImage(File(pickedImage.path));
        if (croppedImage != null) {
          image = croppedImage;
          log("Image uploaded locally");

          await ProfileRepository()
              .AddProfileImage(
                  GlobalizationProfile.Empprofile!.overview!.employee_id, image!)
              .then(
            (value) {
              if (value[0] == true) {
                Imgurl = value[1];
                imageLoading = false;
                notifyListeners();
              } else {
                CommonWidgets().snackBar(value[0], context);
                imageLoading = false;
                notifyListeners();
              }
            },
          );
          notifyListeners();
        }
      }
    } catch (e) {
      log(e.toString());
      imageLoading = false;
      notifyListeners();
    }
  }

  void addskillFun(BuildContext context) {
    skills.insert(0, skillController.text);
    Navigator.pop(context);
    notifyListeners();
  }

  String? nameVerfication(String? name) {
    // Define the regex pattern for a valid name
    RegExp nameRegExp = RegExp(r'^[A-Za-z\s]+$');

    // Check if the name matches the regex
    if (name!.isEmpty) {
      return 'Name cannot be empty';
    } else if (!nameRegExp.hasMatch(name)) {
      return 'Name should only contain letters and spaces';
    }

    return null;
  }

  String? validatePhoneNumber(String? phoneNumber) {
    // Define the regex pattern for a valid phone number
    RegExp phoneRegExp = RegExp(r'^\+?[0-9]{10,15}$');

    // Check if the phone number is empty
    if (phoneNumber!.isEmpty) {
      // return 'Phone number cannot be empty';
      return null;
    }
    // Check if the phone number matches the regex pattern
    else if (!phoneRegExp.hasMatch(phoneNumber)) {
      return 'Phone number should be between 10 to 15 digits, optionally starting with a "+"';
    }

    return null; // Return null if the phone number is valid
  }

  String? validateAddress(String? address) {
    // Corrected regex pattern for Dart
    final RegExp addressRegExp = RegExp(r"^[a-zA-Z0-9\s,.'\-]+$");

    // Check if the address is empty
    if (address!.isEmpty) {
      return null;
    }

    // Check if the address matches the regex pattern
    if (!addressRegExp.hasMatch(address)) {
      return 'Address contains invalid characters';
    }

    // Optional: Check if the address is too short
    if (address.length < 5) {
      return 'Address is too short';
    }

    return null; // Return null if the address is valid
  }

  String? validateJobTitle(String? jobTitle) {
    // Regex pattern for a valid job title
    final RegExp jobTitleRegExp = RegExp(r"^[a-zA-Z\s,.'\-]+$");

    // Check if the job title is empty
    if (jobTitle!.isEmpty) {
      return 'Job title cannot be empty';
    }

    // Check if the job title matches the regex pattern
    if (!jobTitleRegExp.hasMatch(jobTitle)) {
      return 'Job title contains invalid characters';
    }

    // Optional: Check if the job title is too short
    if (jobTitle.length < 3) {
      return 'Job title is too short';
    }

    return null; // Return null if the job title is valid
  }

  String? validateJobDescription(String? jobDescription) {
    // Regex pattern for a valid job description
    final RegExp jobDescriptionRegExp =
        RegExp(r"^[a-zA-Z0-9\s,.'\-!@#$%^&*()_+=:;?/]+$");

    // Check if the job description is empty
    if (jobDescription!.isEmpty) {
      return null;
    }

    // Check if the job description matches the regex pattern
    if (!jobDescriptionRegExp.hasMatch(jobDescription)) {
      return 'Job description contains invalid characters';
    }

    // Optional: Check if the job description is too short
    if (jobDescription.length < 10) {
      return 'Job description is too short';
    }

    return null; // Return null if the job description is valid
  }

  String? validateEmail(String? email) {
    // Define the regex pattern for a valid email
    final RegExp emailRegExp = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    // Check if the email is empty
    if (email!.isEmpty) {
      return 'Email cannot be empty';
    }

    // Check if the email matches the regex pattern
    if (!emailRegExp.hasMatch(email)) {
      return 'Invalid email format';
    }

    return null; // Return null if the email is valid
  }

  String calculateDuration(String startDateStr, String endDateStr) {
    DateFormat format = DateFormat("yyyy-MM-dd HH:mm:ss.SSS");
    DateTime startDate = format.parse(startDateStr);
    DateTime endDate = format.parse(endDateStr);

    // Calculate the total difference
    int totalMonths = (endDate.year - startDate.year) * 12 +
        (endDate.month - startDate.month);
    int totalDays = endDate.difference(startDate).inDays;

    // Determine what to return
    if (totalMonths >= 12) {
      int years = totalMonths ~/ 12;
      return '$years ${years == 1 ? "year" : "years"}';
    } else if (totalMonths > 0) {
      return '$totalMonths ${totalMonths == 1 ? "month" : "months"}';
    } else {
      return '$totalDays ${totalDays == 1 ? "day" : "days"}';
    }
  }

  Future<void> doneFun(BuildContext context) async {
    DateFormat format = DateFormat('dd-mm-yyyy');
    if (formKey.currentState!.validate()) {
      List<String> empSkill = [];
      empSkill.addAll(skills.where((element) => element != ""));

      Empoloyee empoloyee = await LocalizationServices().getEmployee();

      Overview overview = Overview(
          employee_id: empoloyee.id,
          name: nameController.text,
          phoneNo: phoneController.text,
          email: emailAddress.text,
          birthday: format.parse(birthday ?? "1-1-1880").toString(),
          gender: gender,
          address: addressController.text,
          skills: empSkill);

      Profile profile = Profile(
        jobTitle: jobTitleController.text,
        jobDescription: jobDescriptionController.text,
        joining_date: GlobalizationProfile.Empprofile!.profile!.joining_date,
        profile_image: Imgurl,
      );

      Experience experience =
          Experience(workExperience: expreience, education: education);

      ProfileAll profileAll = ProfileAll(
          profile: profile, overview: overview, experience: experience);

      try {
        ProfileRepository profile = ProfileRepository();
        isLoading = true;
        notifyListeners();
        await profile.AddProfile(profileAll).then(
          (value) {
            if (value == true) {
              isLoading = false;
              LocalizationServices().addempProfile(profileAll);
              GlobalizationProfile.Empprofile = profileAll;
              Navigator.pop(context);
              CommonWidgets().successSnackBar("Profile Updated", context);
              notifyListeners();
            } else {
              isLoading = false;
              notifyListeners();
              CommonWidgets().snackBar(value, context);
            }
          },
        );
      } on TimeoutException {
        log("time out");
        isLoading = false;
        notifyListeners();
        CommonWidgets().snackBar("Request Timeout", context);
      } catch (e) {
        log(e.toString());
        isLoading = false;
        notifyListeners();
        CommonWidgets().snackBar("Something went wrong", context);
      }
    }
  }
}
