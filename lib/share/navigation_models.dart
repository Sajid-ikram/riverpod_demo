import 'package:flutter/material.dart';

class CustomSuccessScreenArguments {
  final String title;
  final String buttonText;
  final String description;
  final String analyticsEventName;

  final Object? arguments;
  final Widget? widgetOnContinuePressed;

  /// [widgetOnContinuePressed] will be ignored if [onContinuePressed] is not null
  final Function()? onContinuePressed;

  CustomSuccessScreenArguments({
    required this.title,
    this.buttonText = 'Continue',
    required this.description,
    this.arguments,
    this.widgetOnContinuePressed,
    this.onContinuePressed,
    required this.analyticsEventName,
  });
}
