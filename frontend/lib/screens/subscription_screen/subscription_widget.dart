import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';

class SubscriptionWidget {
  Widget subscriptionCard({
    required int selectedIndex,
    required int index,
    required double height,
    required double width,
    required String days,
    required String price,
    bool isPopular = false,
    String? discount,
    required VoidCallback fun,
  }) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: fun,
      child: Container(
        width: width * 0.3,
        height: height * 0.2,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey[100],
          border: Border.all(
            color: isSelected ? primaryLinear2 : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            if (discount != null)
              Container(
                alignment: Alignment.center,
                height: height * 0.03,
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                decoration: BoxDecoration(
                  color: primaryLinear1.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: AutoSizeText(
                  minFontSize: 6,
                  maxLines: 1,
                  "Discount $discount",
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: primaryLinear1),
                ),
              ),
            if (discount != null) const SizedBox(height: 8),
            if (isPopular == true)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: primaryLinear1,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "Popular",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            if (isPopular == true) const SizedBox(height: 8),
            AutoSizeText(
              "$days Months",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            AutoSizeText(
              minFontSize: 12,
              price,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
