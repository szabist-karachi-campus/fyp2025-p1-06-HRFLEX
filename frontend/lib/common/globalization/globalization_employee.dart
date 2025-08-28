import 'package:hrflex/models/Employee.dart';

class GlobalizationEmployee {
  static Empoloyee? employee;


  // when logout
  static void globalizationEmployeeRemove() {
    employee = null;
  }
}
