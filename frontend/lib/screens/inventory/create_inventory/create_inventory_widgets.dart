import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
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

  Widget pickerWidget(String svg, VoidCallback fun) {
    return InkWell(
      onTap: fun,
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: primaryLinear2, width: 1.5)),
        child: Center(
          child: SvgPicture.asset(
            "assets/svg/$svg.svg",
            color: primaryLinear1,
            height: 40,
          ),
        ),
      ),
    );
  }
}
