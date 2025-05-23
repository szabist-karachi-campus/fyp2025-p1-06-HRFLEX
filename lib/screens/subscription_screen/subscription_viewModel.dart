import 'package:stacked/stacked.dart';
import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionViewmodel extends BaseViewModel {
   bool _isLoading = true;
   int selectedIndex = 1;
   List<Package> _packages = [];

   void init(){
    _loadPackages();

   }

  Future<void> _loadPackages() async {
    try {
      final offerings = await Purchases.getOfferings();
      if (offerings.current != null) {
          _packages = offerings.current!.availablePackages;
          _isLoading = false;
           notifyListeners();
      }
    } catch (e) {
      print('Error loading packages: $e');
       _isLoading = false;
        notifyListeners();
    }
  }

    Future<void> _makePurchase(Package package) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final success = await RevenueCatService.purchasePackage(package);
      
      _isLoading = false;
      notifyListeners();
      
      if (success) {
        _showSuccessDialog();
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      _showErrorDialog('Purchase failed: $e');
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Success!'),
        content: Text('You are now a premium member!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop(); // Go back to main screen
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

    void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
 
}
