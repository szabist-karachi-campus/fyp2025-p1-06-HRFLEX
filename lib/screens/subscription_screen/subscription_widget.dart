import 'package:flutter/material.dart';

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
        width: width * 0.25,
        height: height * 0.2,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey[100],
          border: Border.all(
            color: isSelected ? Colors.pink : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            if (discount != null)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                decoration: BoxDecoration(
                  color: Colors.pink[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Discount $discount \$",
                  style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink),
                ),
              ),
            if (discount != null) const SizedBox(height: 8),
            if (isPopular == true)
              Positioned(
                top: -5,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.pink,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Popular",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            if (isPopular == true) const SizedBox(height: 8),
            Text(
              "$days Months",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              price,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
