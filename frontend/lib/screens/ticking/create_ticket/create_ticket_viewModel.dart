import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/repositories/ticking_repository.dart';
import 'package:stacked/stacked.dart';

class CreateTicketViewmodel extends BaseViewModel {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  BuildContext? context;
  TickingRepository? tickingRepository;
  CommonWidgets? commonWidgets;
  late String role;
  late List<String> categories;

  CreateTicketViewmodel(this.context, this.role) {
    this.tickingRepository = TickingRepository();
    this.commonWidgets = CommonWidgets();
    categories = role == "employee"
        ? ["Admin", "IT", "HR", "Finance"]
        : role == "hr"
            ? ["Admin", "IT", "Finance"]
            : role == "admin"
                ? ["HR", "IT", "Finance"]
                : role == "it"
                    ? ["HR", "Admin", "Finance"]
                    : ["HR", "IT", "Admin"];
  }

  String? selectedCategory;
  String? selectedPriority;

  List<String> priorities = ["Low", "Medium", "High"];

  bool isLoading = false;

  void onInit() {
    selectedCategory = categories.first;
    selectedPriority = priorities.first;
    notifyListeners();
  }

  String? validateText(String? value) {
    if (value == null || value.isEmpty) return "This field is required.";
    return null;
  }

  Future<void> submitTicket(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    if (selectedCategory == null || selectedPriority == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select category and priority.")),
      );
      return;
    }
    try {
      isLoading = true;
      notifyListeners();

      final response = await tickingRepository?.createTicket(
        titleController.text.trim(),
        descriptionController.text.trim(),
        selectedCategory ?? "HR",
        selectedPriority!,
        GlobalizationEmployee.employee?.company_id ?? "",
        GlobalizationEmployee.employee?.id ?? "",
      );

      isLoading = false;
      notifyListeners();

      if (response[0] == true) {
        Navigator.pop(context, true);
        commonWidgets?.successSnackBar("Ticket Created Successfully!", context);
      } else {
        final message = response[0].toString();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
    } catch (e) {
      isLoading = false;
      notifyListeners();
      commonWidgets?.snackBar("Something went wrong!", context);
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
