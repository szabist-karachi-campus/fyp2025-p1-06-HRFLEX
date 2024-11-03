import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';


class OnboardingLocalStorageRepo extends BaseViewModel{


  Future<void> setOnbsoardingStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isOnBoard",true);
    notifyListeners();
  }

}