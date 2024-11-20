import 'package:hrflex/models/Employee.dart';

class GlobalizationEmployee {
  static Empoloyee? employee;

  static void globalizationEmployeeRemove() {
    employee = null;
  }
}
