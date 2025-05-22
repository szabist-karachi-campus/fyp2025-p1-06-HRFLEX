import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';

class CreateInventoryWidgets {
  Widget quantityButton(
      double height, double width, IconData icon, VoidCallback fun) {
    return Container(
      width: width * 0.12,
      height: height * 0.05,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
              colors: [primaryLinear1, primaryLinear2],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter)),
      child: IconButton(
        onPressed: fun,
        icon: Icon(icon),
        color: Colors.white,
      ),
    );
  }
}
