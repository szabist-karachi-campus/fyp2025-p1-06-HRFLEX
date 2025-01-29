import 'dart:convert';
import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/companyInfo.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalizationServices {
  Future<void> addCompany(Company company) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    _prefs.setString('company_id', company.id);
    _prefs.setString("compName", company.Companyname);
    _prefs.setString("compEmail", company.email);
    _prefs.setBool('isInitalSetup', company.isInitalSetup!);
  }

  Future<void> addCompanyProfile(CompanyProfile companyProfile) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String compProfile = jsonEncode(companyProfile.toJson());
    _prefs.setString("companyProfile", compProfile);
    log(_prefs.getString("companyProfile").toString());
  }

  Future<void> removeCompanyProfile() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    _prefs.remove("companyProfile");
  }

  Future<void> addEmployee(Empoloyee employee) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    _prefs.setString("employee_id", employee.id);
    _prefs.setString("employeeName", employee.employeeName);
    _prefs.setString("employeeEmail", employee.email);
    _prefs.setString('gender', employee.gender);
    _prefs.setString('joinedAt', employee.joinedAt);
    _prefs.setString('designation', employee.designation);
    _prefs.setString('department', employee.department);
    _prefs.setString("compName", employee.company);
    _prefs.setString(("company_id"), employee.company_id);
    _prefs.setString('role', employee.role);
  }

  Future<void> removeEmployee() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.remove("employeeName");
    _prefs.remove("employeeEmail");
    _prefs.remove('gender');
    _prefs.remove('joinedAt');
    _prefs.remove('designation');
    _prefs.remove('department');
    _prefs.remove("compName");
    _prefs.remove('role');
  }

  Future<void> removeCompany() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.remove("compName");
    _prefs.remove("compEmail");
  }

  Future<Company> getCompany() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String? id = _prefs.getString('company_id');
    String? companyName = _prefs.getString('compName');
    String? companyEmail = _prefs.getString('compEmail');

    Company company =
        Company(id: id!, Companyname: companyName!, email: companyEmail!);

    return company;
  }

  Future<Empoloyee> getEmployee() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    String? empId = _prefs.getString('employee_id');
    String? employeeName = _prefs.getString('employeeName');
    String? employeeEmail = _prefs.getString('employeeEmail');
    String? gender = _prefs.getString('gender');
    String? joinedAt = _prefs.getString('joinedAt');
    String? designation = _prefs.getString('designation');
    String? department = _prefs.getString('department');
    String? company = _prefs.getString("compName");
    String? company_id = _prefs.getString("company_id");
    String? role = _prefs.getString("role");

    Empoloyee employee = Empoloyee(
        id: empId!,
        employeeName: employeeName!,
        email: employeeEmail!,
        gender: gender!,
        joinedAt: joinedAt!,
        designation: designation!,
        department: department!,
        company: company!,
        company_id: company_id!,
        role: role!);

    return employee;
  }

  Future<void> addCompanyInitalInfo(CompanyInfo companyInfo) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.setString('CcompanyName', companyInfo.companyName);
    _prefs.setString('Cindustry', companyInfo.industry);
    _prefs.setString('CregisteredIn', companyInfo.registeredIn);
    _prefs.setString('CstartingDate', companyInfo.startingDate.toString());
  }

  Future<void> removeCompanyInitalInfo() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.remove('CcompanyName');
    _prefs.remove('Cindustry');
    _prefs.remove('CregisteredIn');
    _prefs.remove('CstartingDate');
  }

  Future<void> addCompanyInfotoGlobal() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    String? companyName = _prefs.getString('CcompanyName');
    if (companyName == null) {
      return;
    }
    String? industry = _prefs.getString('Cindustry');
    String? registeredIn = _prefs.getString('CregisteredIn');
    String? startingDate = _prefs.getString('CstartingDate');

    CompanyInfo companyInfo = CompanyInfo(
        companyName: companyName,
        industry: industry!,
        startingDate: DateTime.parse(startingDate!),
        registeredIn: registeredIn!);

    GlobalizationCompany.companyInfo = companyInfo;
  }

  Future<void> addempProfile(ProfileAll profileAll) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String profile = jsonEncode(profileAll.toJson());
    _prefs.setString("empProfile", profile);

    log("sharedpreferences data: ${_prefs.getString("empProfile").toString()}");
  }

  Future<void> removeEmpProfile() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    _prefs.remove("empProfile");
  }

  Future<ProfileAll> getEmpProfile() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String? profile = _prefs.getString("empProfile");
    return ProfileAll.fromJson(jsonDecode(profile!));
  }

  Future<CompanyProfile> getCompanyProfile() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String? companyProfile = _prefs.getString("companyProfile");
    return CompanyProfile.fromJson(jsonDecode(companyProfile!));
  }
}
