import 'package:hrflex/models/Company.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalizationServices {
  Future<void> addCompany(Company company) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.setString("compName", company.Companyname);
    _prefs.setString("compEmail", company.email);
  }

  Future<void> addEmployee(Empoloyee employee) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.setString("employeeName", employee.employeeName);
    _prefs.setString("employeeEmail", employee.email);
    _prefs.setString("compName", employee.company);
    _prefs.setString('role', employee.role);

    //// TODO: add complete employee data to local
  }

  Future<void> removeEmployee() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.remove("employeeName");
    _prefs.remove("employeeEmail");
    _prefs.remove("compName");
    _prefs.remove('role');

    //// TODO: add complete employee data to local
  }

  Future<void> removeCompany() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.remove("compName");
    _prefs.remove("compEmail");
  }
}
