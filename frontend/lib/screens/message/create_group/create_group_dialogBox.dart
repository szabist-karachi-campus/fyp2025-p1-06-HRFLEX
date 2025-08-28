import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/screens/message/message_viewModel.dart';

// class GroupCreationDialog extends StatefulWidget {
//   final List<ProfileAll> allEmployees;
//   final Function(String groupName, List<String> selectedParticipants) onCreateGroup;

//   const GroupCreationDialog({
//     Key? key,
//     required this.allEmployees,
//     required this.onCreateGroup,
//   }) : super(key: key);

//   @override
//   _GroupCreationDialogState createState() => _GroupCreationDialogState();
// }

// class _GroupCreationDialogState extends State<GroupCreationDialog> {
//   final TextEditingController _groupNameController = TextEditingController();
//   final Set<String> _selectedParticipants = <String>{};
//   bool _isCreating = false;

//   @override
//   void dispose() {
//     _groupNameController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Container(
//         width: MediaQuery.of(context).size.width * 0.9,
//         height: MediaQuery.of(context).size.height * 0.7,
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Create Group',
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: primaryLinear1,
//                   ),
//                 ),
//                 IconButton(
//                   onPressed: () => Navigator.pop(context),
//                   icon: const Icon(Icons.close),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),

//             // Group Name Input
//             TextField(
//               controller: _groupNameController,
//               decoration: InputDecoration(
//                 labelText: 'Group Name',
//                 hintText: 'Enter group name',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 prefixIcon: const Icon(Icons.group),
//               ),
//             ),
//             const SizedBox(height: 20),

//             // Participants Header
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Select Participants',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.grey[700],
//                   ),
//                 ),
//                 Text(
//                   '${_selectedParticipants.length} selected',
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: primaryLinear1,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),

//             // Participants List
//             Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey[300]!),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: ListView.builder(
//                   itemCount: widget.allEmployees.length,
//                   itemBuilder: (context, index) {
//                     final employee = widget.allEmployees[index];
//                     final isSelected = _selectedParticipants.contains(employee.id);

//                     return ListTile(
//                       leading: CircleAvatar(
//                         backgroundColor: primaryLinear1,
//                         child: Text(
//                           employee.overview.?.isNotEmpty == true
//                               ? employee.name![0].toUpperCase()
//                               : 'U',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                       title: Text(
//                         employee.name ?? 'Unknown',
//                         style: const TextStyle(fontWeight: FontWeight.w500),
//                       ),
//                       subtitle: Text(
//                         employee.email ?? '',
//                         style: TextStyle(color: Colors.grey[600], fontSize: 12),
//                       ),
//                       trailing: Checkbox(
//                         value: isSelected,
//                         onChanged: (bool? value) {
//                           setState(() {
//                             if (value == true) {
//                               _selectedParticipants.add(employee.id!);
//                             } else {
//                               _selectedParticipants.remove(employee.id!);
//                             }
//                           });
//                         },
//                         activeColor: primaryLinear1,
//                       ),
//                       onTap: () {
//                         setState(() {
//                           if (isSelected) {
//                             _selectedParticipants.remove(employee.id!);
//                           } else {
//                             _selectedParticipants.add(employee.id!);
//                           }
//                         });
//                       },
//                     );
//                   },
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),

//             // Create Button
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _canCreateGroup() ? _createGroup : null,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: primaryLinear1,
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: _isCreating
//                     ? const SizedBox(
//                         height: 20,
//                         width: 20,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 2,
//                         ),
//                       )
//                     : const Text(
//                         'Create Group',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.white,
//                         ),
//                       ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   bool _canCreateGroup() {
//     return _groupNameController.text.trim().isNotEmpty &&
//            _selectedParticipants.length >= 2 &&
//            !_isCreating;
//   }

//   void _createGroup() async {
//     if (!_canCreateGroup()) return;

//     setState(() {
//       _isCreating = true;
//     });

//     try {
//       await widget.onCreateGroup(
//         _groupNameController.text.trim(),
//         _selectedParticipants.toList(),
//       );
//       Navigator.pop(context);
//     } catch (e) {
//       setState(() {
//         _isCreating = false;
//       });
//       // Handle error - you might want to show a snackbar here
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to create group: $e')),
//       );
//     }
//   }
// }

class CreateGroupDialogbox {
  Widget createGroupDialog(
      double height,
      double width,
      TextEditingController controller,
      CommonWidgets commonWidgets,
      List<ProfileAll> profileAll,
      MessageViewmodel viewModel) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: StatefulBuilder(
        builder: (context, setState) {
          // Get selected users count
          int selectedCount =
              profileAll.where((user) => user.isSelected == true).length;

          return Container(
            height: height * 0.8,
            width: width * 0.9,
            padding: const EdgeInsets.all(0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                // Header with gradient background
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryLinear1, primaryLinear2],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Create Group',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '$selectedCount members selected',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Content area
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Group Name Input with improved styling
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: TextField(
                            controller: controller,
                            decoration: InputDecoration(
                              hintText: "Enter Group Name",
                              hintStyle: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 16,
                              ),
                              prefixIcon: const Icon(
                                Icons.group,
                                color: primaryLinear1,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.all(16),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Section header with select all option
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Select Members',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  bool allSelected = profileAll
                                      .every((user) => user.isSelected == true);
                                  for (var user in profileAll) {
                                    user.isSelected = !allSelected;
                                  }
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: primaryLinear1.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  profileAll.every(
                                          (user) => user.isSelected == true)
                                      ? 'Deselect All'
                                      : 'Select All',
                                  style: const TextStyle(
                                    color: primaryLinear1,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // User list with improved UI
                        Expanded(
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            itemCount: profileAll.length,
                            itemBuilder: (context, index) {
                              final user = profileAll[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color: user.isSelected == true
                                      ? primaryLinear1.withOpacity(0.05)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: user.isSelected == true
                                        ? primaryLinear1.withOpacity(0.3)
                                        : Colors.grey.shade200,
                                    width: user.isSelected == true ? 2 : 1,
                                  ),
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  onTap: () {
                                    setState(() {
                                      user.isSelected =
                                          !(user.isSelected ?? false);
                                    });
                                  },
                                  leading: Stack(
                                    children: [
                                      Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.grey.shade200,
                                          border: Border.all(
                                            color: user.isSelected == true
                                                ? primaryLinear1
                                                : Colors.transparent,
                                            width: 2,
                                          ),
                                        ),
                                        child: ClipOval(
                                          child: user.profile.profile_image ==
                                                  ""
                                              ? Icon(
                                                  Icons.person,
                                                  color: Colors.grey.shade600,
                                                  size: 24,
                                                )
                                              : Image.network(
                                                  user.profile.profile_image!,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error,
                                                      stackTrace) {
                                                    return Icon(
                                                      Icons.person,
                                                      color:
                                                          Colors.grey.shade600,
                                                      size: 24,
                                                    );
                                                  },
                                                ),
                                        ),
                                      ),
                                      if (user.isSelected == true)
                                        Positioned(
                                          bottom: 0,
                                          right: 0,
                                          child: Container(
                                            height: 20,
                                            width: 20,
                                            decoration: BoxDecoration(
                                              color: primaryLinear1,
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: Colors.white,
                                                width: 2,
                                              ),
                                            ),
                                            child: const Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 12,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  title: Text(
                                    user.overview.name!,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: user.isSelected == true
                                          ? primaryLinear1
                                          : Colors.black87,
                                    ),
                                  ),
                                  subtitle: Text(
                                    user.profile.jobTitle!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  trailing: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    height: 24,
                                    width: 24,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: user.isSelected == true
                                          ? primaryLinear1
                                          : Colors.transparent,
                                      border: Border.all(
                                        color: user.isSelected == true
                                            ? primaryLinear1
                                            : Colors.grey.shade400,
                                        width: 2,
                                      ),
                                    ),
                                    child: user.isSelected == true
                                        ? const Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: 16,
                                          )
                                        : null,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom action area
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Show selected members count
                      if (selectedCount > 0)
                        Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: primaryLinear1.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '$selectedCount member${selectedCount > 1 ? 's' : ''} selected',
                            style: const TextStyle(
                              color: primaryLinear1,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                      // Create button with improved styling
                      Container(
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: selectedCount > 0 &&
                                    controller.text.trim().isNotEmpty
                                ? [primaryLinear1, primaryLinear2]
                                : [Colors.grey.shade300, Colors.grey.shade400],
                          ),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: selectedCount > 0 &&
                                  controller.text.trim().isNotEmpty
                              ? [
                                  BoxShadow(
                                    color: primaryLinear1.withOpacity(0.3),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : [],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(25),
                            onTap: selectedCount > 0 &&
                                    controller.text.trim().isNotEmpty
                                ? () {
                                    List<String> selectedUserIds = profileAll
                                        .where((u) => u.isSelected == true)
                                        .map((u) => u.overview.employee_id)
                                        .toList();

                                    selectedUserIds.add(
                                        GlobalizationEmployee.employee?.id ??
                                            "");

                                    viewModel.createChatRoom(
                                        groupName: controller.text,
                                        selectedIds: selectedUserIds,
                                        companyId: GlobalizationEmployee
                                                .employee?.company_id ??
                                            "",
                                        creatorId: GlobalizationEmployee
                                                .employee?.id ??
                                            "",
                                        isGroup: true);
                                    Navigator.pop(context);
                                  }
                                : null,
                            child: Container(
                              alignment: Alignment.center,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.group_add,
                                    color: selectedCount > 0 &&
                                            controller.text.trim().isNotEmpty
                                        ? Colors.white
                                        : Colors.grey.shade600,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Create Group',
                                    style: TextStyle(
                                      color: selectedCount > 0 &&
                                              controller.text.trim().isNotEmpty
                                          ? Colors.white
                                          : Colors.grey.shade600,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
