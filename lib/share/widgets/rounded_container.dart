import 'package:flutter/material.dart';

class RoundedContainer extends StatelessWidget {
  final Color backgroundColor;
  final Widget child;
  final double borderRadius;
  final BoxBorder? border;
  final double? height;

  const RoundedContainer({
    this.backgroundColor = const Color(0xFF1E1E20),
    required this.child,
    Key? key,
    this.borderRadius = 20,
    this.border,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 57.0,
      decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: border),
      padding: const EdgeInsets.symmetric(
        horizontal: 15.0,
      ),
      child: child,
    );
  }
}
