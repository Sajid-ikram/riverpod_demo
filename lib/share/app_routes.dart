import 'package:flutter/material.dart';

class AppRoutes {
  final BuildContext context;

  AppRoutes(this.context);
  Future push(Widget? widget) async {
    if (widget == null) {
      return;
    }
    //AnalyicsService.logScreenViewEvent(widget);

    return await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => widget,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0); // Start off-screen (to the right).
          const end = Offset.zero;        // End at the current screen position.
          const curve = Curves.ease;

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


  // added some animation to the pushReplacement method

  /*Future pushReplacement(Widget widget) async {
    AnalyicsService.logScreenViewEvent(widget);
    return await Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => widget,
      ),
    );
  }*/
  Future pushReplacement(Widget widget) async {
    //AnalyicsService.logScreenViewEvent(widget);

    return await Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => widget,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0); // Start off-screen (to the right).
          const end = Offset.zero;        // End at the current screen position.
          const curve = Curves.ease;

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


  /*Future pushAndRemoveUntil(Widget? widget) async {
    if (widget == null) {
      return;
    }
    AnalyicsService.logScreenViewEvent(widget);
    return await Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => widget,
      ),
      (route) => false,
    );
  }*/
  Future pushAndRemoveUntil(Widget? widget) async {
    if (widget == null) {
      return;
    }
    //AnalyicsService.logScreenViewEvent(widget);

    return await Navigator.pushAndRemoveUntil(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => widget,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0); // Start off-screen (to the right).
          const end = Offset.zero;        // End at the current screen position.
          const curve = Curves.ease;

          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
      ),
          (route) => false, // Removes all existing routes.
    );
  }


  //pop until
  void popUntil() {
    Navigator.popUntil(
      context,
      (route) => route.isFirst,
    );
  }

  //pop
  void pop() {
    if (Navigator.canPop(context)) {
      return Navigator.pop(context);
    }
  }
}
