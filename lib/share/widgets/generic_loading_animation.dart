import 'package:flutter/material.dart';

class GenericLoadingAnimation extends StatelessWidget {
  const GenericLoadingAnimation(
      {Key? key,
      this.height = 30,
      this.width = 30,
      this.color,
      this.strokeWidth = 3.0})
      : super(key: key);
  final double height;
  final double width;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: height,
        width: width,
        child: CircularProgressIndicator(
          color: color,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}
