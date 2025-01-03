import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class SkillPopupViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController skilController = TextEditingController();

  String? validateSkill(String? skill) {
    // Regex pattern for a valid skill (letters, numbers, spaces, and special characters like hyphen)
    final RegExp skillRegExp = RegExp(r"^[a-zA-Z0-9\s\-]+$");

    // Check if the skill is empty
    if (skill!.isEmpty) {
      return 'Skill cannot be empty';
    }

    // Check if the skill matches the regex pattern
    if (!skillRegExp.hasMatch(skill)) {
      return 'Skill contains invalid characters';
    }

    // Optional: Check if the skill is too short
    if (skill.length < 2) {
      return 'Skill name is too short';
    }

    return null; // Return null if the skill is valid
  }

  void addSkill(BuildContext context) {
    if (formKey.currentState!.validate()) {
      Navigator.pop(context, skilController.text);
    }
  }
}
