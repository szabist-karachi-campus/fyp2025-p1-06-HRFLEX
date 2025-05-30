import 'dart:convert';
import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/services/revenueCat_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionViewmodel extends BaseViewModel {
  Package? annual;
  Package? monthly;
  double annualTotalPriceAfterDiscoundPrice = 0;
  double annualTotalDiscount = 0;
  bool isLoading = false;
  int selectedIndex = 1;
  List<Package> _packages = [];

  void init() {
    loadPackages();
  }

  Future<void> loadPackages() async {
    try {
      isLoading = true;
      notifyListeners();
      final offerings = await Purchases.getOfferings();
      annual = offerings.current?.annual;
      monthly = offerings.current?.monthly;

      String? discountedPriceStr = annual!.storeProduct.subscriptionOptions
          ?.firstWhere(
            (option) => option.introPhase != null,
            orElse: () => annual!.storeProduct.defaultOption!,
          )
          .introPhase
          ?.price
          .formatted;

// Clean the string to extract numeric value
      annualTotalDiscount = double.parse(
        discountedPriceStr!.replaceAll(RegExp(r'[^\d.]'), ''),
      );

      double fullPrice = annual!.storeProduct.price;

// 💰 Discount amount
      annualTotalPriceAfterDiscoundPrice = fullPrice - annualTotalDiscount;

      log("[Subscription Log->] Discounted Price: $annualTotalDiscount");
      log("[Subscription Log->] Discount Amount: $annualTotalPriceAfterDiscoundPrice");

      if (offerings.current != null) {
        _packages = offerings.current!.availablePackages;
        isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error loading packages: $e');
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> makePurchase(Package package, BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();

      final success = await RevenueCatService.purchasePackage(package);

      isLoading = false;
      notifyListeners();

      if (success) {
        // ignore: use_build_context_synchronously
        showSuccessDialog(context);
      }
    } catch (e) {
      log("[Subscription Log] $e");
      isLoading = false;
      notifyListeners();
      // ignore: use_build_context_synchronously
      _showErrorDialog('Purchase failed: $e', context);
    }
  }

  Future<void> showSuccessDialog(BuildContext context) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Success!'),
        content: const Text('You are now a premium member!'),
        actions: [
          TextButton(
            onPressed: () {
              final initalSetup = _prefs.getBool('initalSetup') ?? false;
              if (GlobalizationCompany.company!.isInitalSetup != true) {
                _prefs.setBool("initalSetup", false);
                Navigator.pushNamedAndRemoveUntil(
                  // ignore: use_build_context_synchronously
                  context,
                  "/company_inital_setup",
                  (route) => false,
                );
              } else {
                _prefs.setBool("initalSetup", true);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/company_home",
                  (route) => false,
                );
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
