import 'package:hrflex/models/Employee.dart';

class Task {
  String projectName;
  List<String> taskTitle;
  List<String> description;
  String date;
  String priority;
  int workDone;
  List<Empoloyee> employees;

  Task({
    required this.projectName,
    required this.taskTitle,
    required this.description,
    required this.date,
    required this.priority,
    required this.workDone,
    required this.employees,
  });

  // Convert JSON to Task object
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      projectName: json['projectName'],
      taskTitle: List<String>.from(json['taskTitle']),
      description: List<String>.from(json['description']),
      date: json['date'],
      priority: json['priority'],
      workDone: json['workDone'],
      employees: (json['employees'] as List)
          .map((e) => Empoloyee.fromJson(e))
          .toList(),
    );
  }

  // Convert Task object to JSON
  Map<String, dynamic> toJson() {
    return {
      'projectName': projectName,
      'taskTitle': taskTitle,
      'description': description,
      'date': date,
      'priority': priority,
      'workDone': workDone,
      'employees': employees.map((e) => e.toJson()).toList(),
    };
  }
}

List<Task> tasks = [
//   Task(
//     projectName: "Project Alpha",
//     taskTitle: ["Task 1", "Task 2"],
//     description: ["Description 1", "Description 2"],
//     date: "2024-12-10",
//     priority: "High",
//     workDone: 29,
//     employees: [
//       Empoloyee(
//           id: "",
//           employeeName: "Shaheer",
//           email: "aaa",
//           gender: "Male",
//           joinedAt: "10-2.2024",
//           designation: "hhheello",
//           department: "hhheello",
//           company: "hhheello",
//           company_id: "12344",
//           role: "hhheello")
//     ],
//   ),
//   Task(
//     projectName: "Project Beta",
//     taskTitle: ["Task 3"],
//     description: ["Description 3"],
//     date: "2024-12-11",
//     priority: "Medium",
//     workDone: 55,
//     employees: [
//       Empoloyee(
//           id: "",
//           employeeName: "Shaheer",
//           email: "aaa",
//           gender: "Male",
//           joinedAt: "10-2.2024",
//           designation: "hhheello",
//           department: "hhheello",
//           company: "hhheello",
//           company_id: "123446",
//           role: "hhheello"),
//       Empoloyee(
//           id: "",
//           employeeName: "Shaheer",
//           email: "aaa",
//           gender: "Male",
//           joinedAt: "10-2.2024",
//           designation: "hhheello",
//           department: "hhheello",
//           company: "hhheello",
//           company_id: "123440",
//           role: "hhheello"),
//       Empoloyee(
//           id: "",
//           employeeName: "Shaheer",
//           email: "aaa",
//           gender: "Male",
//           joinedAt: "10-2.2024",
//           designation: "hhheello",
//           department: "hhheello",
//           company: "hhheello",
//           company_id: "1234400",
//           role: "hhheello"),
//     ],
//   ),
//   Task(
//     projectName: "Project Alpha",
//     taskTitle: ["Task 1", "Task 2"],
//     description: ["Description 1", "Description 2"],
//     date: "2024-12-10",
//     priority: "High",
//     workDone: 88,
//     employees: [
//       Empoloyee(
//           id: "",
//           employeeName: "Shaheer",
//           email: "aaa",
//           gender: "Male",
//           joinedAt: "10-2.2024",
//           designation: "hhheello",
//           department: "hhheello",
//           company: "hhheello",
//           company_id: "1234477",
//           role: "hhheello")
//     ],
//   ),
//   // Task(
//   //   projectName: "Project Alpha",
//   //   taskTitle: ["Task 1", "Task 2"],
//   //   description: ["Description 1", "Description 2"],
//   //   date: "2024-12-10",
//   //   priority: "High",
//   //   workDone: 64,
//   //   employees: [
//   //     Empoloyee(
//   //         employeeName: "Shaheer",
//   //         email: "aaa",
//   //         gender: "Male",
//   //         joinedAt: "10-2.2024",
//   //         designation: "hhheello",
//   //         department: "hhheello",
//   //         company: "hhheello",
//   //         company_id: "1234466",
//   //         role: "hhheello")
//   //   ],
//   // ),
//   // Task(
//   //   projectName: "Project Alpha",
//   //   taskTitle: ["Task 1", "Task 2"],
//   //   description: ["Description 1", "Description 2"],
//   //   date: "2024-12-10",
//   //   priority: "High",
//   //   workDone: 12,
//   //   employees: [
//   //     Empoloyee(
//   //         employeeName: "Shaheer",
//   //         email: "aaa",
//   //         gender: "Male",
//   //         joinedAt: "10-2.2024",
//   //         designation: "hhheello",
//   //         department: "hhheello",
//   //         company: "hhheello",
//   //         company_id: "123444343",
//   //         role: "hhheello")
//   //   ],
//   // ),
];
