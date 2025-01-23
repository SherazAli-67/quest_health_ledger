import 'package:flutter/material.dart';

class FlipPageRoute extends PageRouteBuilder {
  final Widget page;

  FlipPageRoute({required this.page})
      : super(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = 0.0;
      const end = 1.0;
      const curve = Curves.easeInOut;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      return AnimatedBuilder(
        animation: animation,
        child: child,
        builder: (context, child) {
          double value = animation.value;
          return Transform(
            transform: Matrix4.rotationY(value * 3.14159), // 180 degrees rotation
            alignment: Alignment.center,
            child: value > 0.5
                ? Transform(
              transform: Matrix4.rotationY(3.14159), // Flip child
              alignment: Alignment.center,
              child: child,
            )
                : child,
          );
        },
      );
    },
  );
}
