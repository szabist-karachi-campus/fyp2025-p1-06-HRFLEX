import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AllEmployeeWiget {

  Widget loadingWidget(double height, double width) {
    return Skeletonizer(
        enabled: true, // Enables skeleton loading effect
        child: ListView.builder(
            itemCount: 5, // Display 5 skeleton items as placeholders
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: ListTile(
                  leading: Container(
                    height: height * 0.06,
                    width: height * 0.06,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade200,
                    ),
                  ),
                  title: Container(
                    width: width * 0.6,
                    height: height * 0.015,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  subtitle: Container(
                    width: width * 0.5,
                    height: height * 0.015,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              );
            }));
  }
}
