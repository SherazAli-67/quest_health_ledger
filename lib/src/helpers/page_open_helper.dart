import 'package:flutter/cupertino.dart';

class PageOpenHelper {
  static void openPageFromBottom(
      {required BuildContext context,
      required Widget child,
      Duration duration = const Duration(milliseconds: 700)}) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: duration, // Adjust animation speed
        reverseTransitionDuration: duration,
        pageBuilder: (context, animation, secondaryAnimation) =>  child,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0); // Start from bottom
          const end = Offset.zero; // End at normal position
          const curve = Curves.easeInOut;

          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
      ),
    );
  }
}