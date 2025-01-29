import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:hrflex/repositories/company_data_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../repositories/profile_repository.dart';

class CompanyProfileViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();

  TextEditingController companyName = TextEditingController();
  TextEditingController companySlogan = TextEditingController();
  TextEditingController companyDescription = TextEditingController();
  TextEditingController websiteLinek = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController minEmployee = TextEditingController();
  TextEditingController maxEmployee = TextEditingController();
  TextEditingController headQuaters = TextEditingController();
  TextEditingController linkedInLink = TextEditingController();
  TextEditingController githubLink = TextEditingController();
  TextEditingController twitterLink = TextEditingController();
  TextEditingController facebookLink = TextEditingController();
  TextEditingController instagramLink = TextEditingController();

  CompanyProfileViewmodel() {
    companyName.text =
        GlobalizationCompanyprofile.companyProfile?.companyName ?? "";
    companySlogan.text =
        GlobalizationCompanyprofile.companyProfile?.companySlogan ?? "";
    websiteLinek.text =
        GlobalizationCompanyprofile.companyProfile?.companyWebsite ?? "";
    phone.text = GlobalizationCompanyprofile.companyProfile?.companyPhone ?? "";
    companyDescription.text =
        GlobalizationCompanyprofile.companyProfile?.companyOverview ?? "";

    // email
    email.text = GlobalizationCompanyprofile.companyProfile?.email ?? "";
    minEmployee.text =
        GlobalizationCompanyprofile.companyProfile?.companySizeMin ?? "";
    maxEmployee.text =
        GlobalizationCompanyprofile.companyProfile?.companySizeMax ?? "";
    headQuaters.text =
        GlobalizationCompanyprofile.companyProfile?.headQuarters ?? "";
    linkedInLink.text =
        GlobalizationCompanyprofile.companyProfile?.companyLinkedinLink ?? "";
    githubLink.text =
        GlobalizationCompanyprofile.companyProfile?.companyGithubLink ?? "";
    twitterLink.text =
        GlobalizationCompanyprofile.companyProfile?.companyTwitterLink ?? "";
    facebookLink.text =
        GlobalizationCompanyprofile.companyProfile?.companyFacebookLink ?? "";
    instagramLink.text =
        GlobalizationCompanyprofile.companyProfile?.companyInstagramLink ?? "";

    // industry
    // location

    Imgurl = GlobalizationCompanyprofile.companyProfile?.companyImgUrl ?? "";
  }

  bool isLoading = false;
  bool isImageLoading = false;
  File? image;
  String Imgurl = "";
  bool imageLoading = false;
  String? selectedIndustry;
  final imagePicker = ImagePicker();

  List<String> industries = [
    "Technology and IT Services",
    "Healthcare",
    "Education",
    "Retail and E-commerce",
    "Manufacturing",
    "Professional Services",
    "Logistics and Supply Chain",
    "Hospitality",
    "Construction and Real Estate",
    "Media and Entertainment",
    "Nonprofits and NGOs",
    "Energy and Utilities",
    "Telecommunications",
    "Startups"
  ];

  Future<void> openMap(double latitude, double longitude) async {
    final String googleMapsUrl =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

    final Uri googleMapsUri = Uri.parse(googleMapsUrl);

    if (await canLaunchUrl(googleMapsUri)) {
      await launchUrl(googleMapsUri);
    } else {
      throw 'Could not launch $googleMapsUrl';
    }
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

  // Function to open a URL

  Future<void> openURL(String url, BuildContext context) async {
    final Uri? uri = Uri.parse(url);

    log(uri.toString());

    if (uri == null || !uri.hasAbsolutePath) {
      // Show error if URL is invalid
      CommonWidgets().snackBar("Invalid url", context);
      return;
    }

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // Handle case where the URL can not  be launched
      print('Could not launch URL: $url');
    }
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
                  GlobalizationCompanyprofile.companyProfile!.companyId, image!)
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
          log(Imgurl.toString());
          notifyListeners();
        }
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());
      isImageLoading = false;
      notifyListeners();
    }
  }

  void industrySelected(BuildContext context, String value) {
    selectedIndustry = value;
    Navigator.of(context).pop();
    notifyListeners();
  }

  String? validateCompanyName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Company Name is required. Please provide a valid company name.';
    }
    // Check if the company name is too short or too long
    if (value.length < 3) {
      return 'Company Name should be at least 3 characters long.';
    }
    if (value.length > 100) {
      return 'Company Name should not exceed 100 characters.';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required. Please provide a valid email address.';
    }
    // Regular expression for email validation
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zAZ0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address. Example: example@domain.com';
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value != null && value.isNotEmpty) {
      // Regular expression for phone number validation (assuming 10 digits)
      final phoneRegex = RegExp(r'^[0-9]{10}$');
      if (!phoneRegex.hasMatch(value)) {
        return 'Phone number should contain exactly 10 digits.';
      }
    }
    return null;
  }

  String? validateMinEmployee(String? value) {
    if (value != null && value.isNotEmpty) {
      final minEmployee = int.tryParse(value);
      if (minEmployee == null || minEmployee <= 0) {
        return 'Minimum number of employees must be a positive integer greater than 0.';
      }
    }
    return null;
  }

  String? validateMaxEmployee(String? value) {
    if (value != null && value.isNotEmpty) {
      final maxEmployee = int.tryParse(value);
      if (maxEmployee == null || maxEmployee <= 0) {
        return 'Maximum number of employees must be a positive integer greater than 0.';
      }
      if (int.tryParse(minEmployee.text) != null &&
          int.parse(minEmployee.text) > maxEmployee) {
        return 'Maximum number of employees should be greater than or equal to minimum number of employees.';
      }
    }
    return null;
  }

  String? validateUrl(String? value) {
    if (value != null && value.isNotEmpty) {
      // URL regex for validation
      final urlRegex = RegExp(r'^(https?|chrome):\/\/[^\s$.?#].[^\s]*$');
      if (!urlRegex.hasMatch(value)) {
        return 'Please enter a valid URL. Example: https://www.example.com';
      }
    }
    return null;
  }

  String? validateHeadquarters(String? value) {
    // Allow null or empty, but if provided, check for reasonable length
    if (value != null && value.isNotEmpty && value.length > 200) {
      return 'Headquarters description should not exceed 200 characters.';
    }
    return null;
  }

  String? validateSlogan(String? value) {
    // Allow null or empty, but if provided, check for reasonable length
    if (value != null && value.isNotEmpty && value.length > 100) {
      return 'Slogan should not exceed 100 characters.';
    }
    return null;
  }

  String? validateDescription(String? value) {
    // Allow null or empty, but if provided, check for reasonable length
    if (value != null && value.isNotEmpty && value.length > 500) {
      return 'Description should not exceed 500 characters.';
    }
    return null;
  }

  String? validateLinkedIn(String? value) {
    return validateUrl(value);
  }

  String? validateGitHub(String? value) {
    return validateUrl(value);
  }

  String? validateTwitter(String? value) {
    return validateUrl(value);
  }

  String? validateFacebook(String? value) {
    return validateUrl(value);
  }

  String? validateInstagram(String? value) {
    return validateUrl(value);
  }

  void doneFun(BuildContext context) {
    if (formKey.currentState!.validate()) {
      CompanyProfile companydata = CompanyProfile(
          companyId: GlobalizationCompanyprofile.companyProfile!.companyId,
          companyName: companyName.text,
          companyImgUrl: Imgurl,
          companySlogan: companySlogan.text,
          companyCreatedAt:
              GlobalizationCompanyprofile.companyProfile!.companyCreatedAt,
          companyOverview: companyDescription.text,
          companyWebsite: websiteLinek.text,
          companyPhone: phone.text,
          email: email.text,
          company_industry:
              GlobalizationCompanyprofile.companyProfile!.company_industry,
          companySizeMin: minEmployee.text,
          companySizeMax: maxEmployee.text,
          headQuarters: headQuaters.text,
          companyLinkedinLink: linkedInLink.text,
          companyGithubLink: githubLink.text,
          companyFacebookLink: facebookLink.text,
          companyTwitterLink: twitterLink.text,
          companyInstagramLink: instagramLink.text,
          companyLocation:
              GlobalizationCompanyprofile.companyProfile!.companyLocation);

      try {
        isLoading = true;
        notifyListeners();
        CompanyDataRepository().companyProfileUpdate(companydata).then(
          (value) {
            if (value == true) {
              CommonWidgets().successSnackBar("Successfully Added", context);
              LocalizationServices().addCompanyProfile(companydata);
              GlobalizationCompanyprofile.companyProfile = companydata;

              isLoading = false;
              notifyListeners();
              Navigator.pop(context);
            } else {}
          },
        );
      } catch (e) {
        log(e.toString());
      }
    } else {
      log("not done");
    }
  }
}
