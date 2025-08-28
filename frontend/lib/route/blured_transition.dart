import 'dart:ui';

import 'package:flutter/material.dart';

PageRouteBuilder createRouteBlurredBackground(Widget page) {
  return PageRouteBuilder(
    opaque: false,
    reverseTransitionDuration: const Duration(milliseconds: 250),
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return Stack(
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 6 * animation.value,
              sigmaY: 6 * animation.value,
            ),
            child: Container(
              color: Colors.black.withOpacity(0.30), // Transparent background
            ),
          ),
          FadeTransition(
            opacity: Tween<double>(begin: 0.0, end: 1.0).animate(animation),
            child: child,
          )
        ],
      );
    },
  );
}
