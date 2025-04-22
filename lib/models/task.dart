import 'package:hrflex/models/task_assigned_profile.dart';

class Task {
  final String id;
  final String companyId;
  final String createdById;
  final List<String> assignedEmployeesId;
  final bool isCompleted;
  final int totalEdits;
  final String projectName;
  final List<String> taskAllTitle;
  final List<String> taskAllDescription;
  final List<DateTime> taskAllDateEdited;
  final String priority;
  final int progressPercentage;
  final List<AssignedProfile> assignedProfiles;

  Task({
    required this.id,
    required this.companyId,
    required this.createdById,
    required this.assignedEmployeesId,
    required this.isCompleted,
    required this.totalEdits,
    required this.projectName,
    required this.taskAllTitle,
    required this.taskAllDescription,
    required this.taskAllDateEdited,
    required this.priority,
    required this.progressPercentage,
    required this.assignedProfiles,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
        id: json['_id'],
        companyId: json['companyId'],
        createdById: json['createdById'],
        assignedEmployeesId: List<String>.from(json['assignedEmployeesId']),
        isCompleted: json['isCompleted'],
        totalEdits: json['totalEdits'],
        projectName: json['projectName'],
        taskAllTitle: List<String>.from(json['taskAlltitle']),
        taskAllDescription: List<String>.from(json['taskAllDescription']),
        taskAllDateEdited: List<String>.from(json['taskAllDateEdited'])
            .map((dateStr) => DateTime.parse(dateStr))
            .toList(),
        priority: json['priority'],
        progressPercentage: json['progressPercentage'],
        assignedProfiles: (json['assignedProfiles'] as List)
            .map((item) => AssignedProfile.fromJson(item))
            .toList());
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'companyId': companyId,
      'createdById': createdById,
      'assignedEmployeesId': assignedEmployeesId,
      'isCompleted': isCompleted,
      'totalEdits': totalEdits,
      'projectName': projectName,
      'taskAlltitle': taskAllTitle,
      'taskAllDescription': taskAllDescription,
      'taskAllDateEdited':
          taskAllDateEdited.map((date) => date.toIso8601String()).toList(),
      'priority': priority,
      'progressPercentage': progressPercentage,
      'assignedProfiles': assignedProfiles,
    };
  }
}
