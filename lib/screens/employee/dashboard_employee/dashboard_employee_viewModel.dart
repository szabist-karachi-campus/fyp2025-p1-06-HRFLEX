import 'dart:async';
import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/services/websocket_service.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class DashboardEmployeeViewmodel extends BaseViewModel {
  late StreamController<String> timeController;

  Future<void> onready() async {
    // if (GlobalizationEmployee.employee?.role == "hr") {
    //   // startBackgroundTask(GlobalizationEmployee.employee?.id ?? "");

    //   // log(GlobalizationEmployee.employee?.id ?? "");
    // }

    timeController = StreamController<String>();
    _emitCurrentTime();

    // Update time every minute.
    Timer.periodic(Duration(minutes: 1), (_) {
      _emitCurrentTime();
    });
    notifyListeners();
  }

  String getGreetingMessage() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 18) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  void _emitCurrentTime() {
    final now = DateTime.now();
    final hours =
        now.hour % 12 == 0 ? 12 : now.hour % 12; // Convert to 12-hour format.
    final minutes =
        now.minute.toString().padLeft(2, '0'); // Ensure two digits for minutes.
    final period = now.hour >= 12 ? 'PM' : 'AM';

    timeController.add('$hours:$minutes $period'); // Emit the formatted time.
  }

  String getCurrentDate() {
    DateFormat dateFormat = DateFormat('EEEE, MMM d');
    DateTime now = DateTime.now();

    return dateFormat.format(now);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timeController.close();
  }
}
