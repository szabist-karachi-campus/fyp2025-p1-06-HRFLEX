import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/screens/employee/profile/profile_view.dart';
import 'package:hrflex/screens/view_employee/view_employee_viewModel.dart';
import 'package:stacked/stacked.dart';

class ViewEmployeeView extends StatelessWidget {
  String? title = "";
  List<ProfileAll>? list = [];
  ViewEmployeeView({super.key, this.title, this.list});

  CommonWidgets commonWidgets = CommonWidgets();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => ViewEmployeeViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.grey[50],
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child: commonWidgets.shadowAppBar(context, "Employee")),
          body: list == null || list!.isEmpty
              ? const Center(
                  child: Text(
                    'No employees found',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: list!.length,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemBuilder: (context, index) {
                    final employee = list![index];
                    return _buildEmployeeTile(context, employee, index);
                  },
                ),
        );
      },
    );
  }

  Widget _buildEmployeeTile(
      BuildContext context, ProfileAll employee, int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: employee.isSelected == true
            ? Border.all(color: Theme.of(context).primaryColor, width: 2)
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            GlobalizationProfile.viewProfile = employee;
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => ProfileView('view')));
            log('Tapped on employee: ${employee.overview.name}');
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Profile Image
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[100],
                  ),
                  child: ClipOval(
                    child: employee.profile.profile_image != null &&
                            employee.profile.profile_image!.isNotEmpty
                        ? Image.network(
                            employee.profile.profile_image!,
                            width: 64,
                            height: 64,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return SvgPicture.asset(
                                "assets/svg/profileImg.svg",
                                fit: BoxFit.cover,
                              );
                            },
                          )
                        : SvgPicture.asset(
                            "assets/svg/profileImg.svg",
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                const SizedBox(width: 16),

                // Employee Information
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Employee Name
                      Text(
                        employee.overview.name ?? 'Unknown Employee',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3748),
                          height: 1.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),

                      // Job Title
                      if (employee.profile.jobTitle != null)
                        Text(
                          employee.profile.jobTitle!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF718096),
                            fontWeight: FontWeight.w500,
                            height: 1.3,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                      const SizedBox(height: 8),

                      // Joining Date
                      if (employee.profile.joining_date != null)
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Icon(
                                Icons.calendar_today_outlined,
                                size: 14,
                                color: Colors.blue[600],
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Joined ${_formatDate(employee.profile.joining_date!)}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),

                      // Skills (if available)
                      if (employee.overview.skills != null &&
                          employee.overview.skills!.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: employee.overview.skills!
                                  .take(3) // Show only first 3 skills
                                  .map((skill) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.indigo[50],
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                            color: Colors.indigo[100]!,
                                            width: 0.5,
                                          ),
                                        ),
                                        child: Text(
                                          skill,
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.indigo[700],
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),

                // Right arrow
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(String date) {
    try {
      DateTime dateTime = DateTime.parse(date);
      List<String> months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec'
      ];
      return '${months[dateTime.month - 1]} ${dateTime.year}';
    } catch (e) {
      return date; // Return original string if parsing fails
    }
  }
}
