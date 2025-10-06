import 'package:flutter/material.dart';

import '../colors.dart';
import '../constants.dart';
import '../utils.dart';
import 'generic_loading_animation.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    Key? key,
    this.onPressed,
    required this.text,
    this.isLoading = false,
    this.isDisabled = false,
    this.backgroundColor,
    this.textColor,
    this.padding = const EdgeInsets.all(0),
    required this.analyticsEventName,
  }) : super(key: key);
  final void Function()? onPressed;
  final String text;
  final bool isLoading;
  final String analyticsEventName;

  final bool isDisabled;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final bool ignore = onPressed == null || isLoading || isDisabled;
    return IgnorePointer(
      ignoring: ignore,
      child: Padding(
        padding: padding,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ??
                (ignore ? AppColors.grey97 : AppColors.primary),
          ),
          onPressed: isDisabled
              ? () {}
              : () {
                  //AnalyicsService.logEvent(analyticsEventName);
                  onPressed?.call();
                },
          child: SizedBox(
            height: 46,
            child: Stack(
              children: [
                Center(
                    child: Text(
                  text,
                  style: TextStyle(color: textColor),
                )),
                if (isLoading)
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GenericLoadingAnimation(
                        height: 20,
                        width: 20,
                        color: AppColors.black,
                        strokeWidth: 2,
                      ),
                      SizedBox(width: 18),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomBnbElevatedButton extends StatelessWidget {
  const CustomBnbElevatedButton({
    super.key,
    this.onPressed,
    this.isDisabled = false,
    required this.text,
    this.loading = false,
    this.horizontalPadding = true,
    required this.analyticsEventName,
  });
  final void Function()? onPressed;
  final String text;
  final bool loading;
  final bool horizontalPadding;
  final bool isDisabled;
  final String analyticsEventName;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomElevatedButton(
        analyticsEventName: analyticsEventName,
        text: text,
        isDisabled: isDisabled,
        onPressed: onPressed,
        isLoading: loading,
        padding: AppUtils.getBnbPaddingOfButton(
          left: horizontalPadding ? ButtonPadding.left : 0,
          right: horizontalPadding ? ButtonPadding.right : 0,
        ),
      ),
    );
  }
}

class CustomBorderButton extends StatelessWidget {
  const CustomBorderButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.loading = false,
    required this.analyticsEventName,
  });
  final String text;
  final void Function() onPressed;
  final bool loading;
  final String analyticsEventName;

  @override
  Widget build(BuildContext context) {
    var buttonStyles = ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      padding: EdgeInsets.zero,
      backgroundColor: const Color(0xFF000000),
      elevation: 0,
      minimumSize: const Size(double.infinity, 46),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
        side: const BorderSide(
          width: 0.5,
          color: Colors.white,
        ),
      ),
    );
    return IgnorePointer(
      ignoring: loading,
      child: ElevatedButton(
          onPressed: loading
              ? () {}
              : () {
                  //AnalyicsService.logEvent(analyticsEventName);
                  onPressed.call();
                },
          style: buttonStyles,
          child: Stack(
            alignment: AlignmentDirectional.center,
            children: [
              Text(
                text,
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
              ),
              if (loading)
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GenericLoadingAnimation(
                      height: 14,
                      width: 14,
                      color: AppColors.white,
                      strokeWidth: 2,
                    ),
                    SizedBox(width: 18),
                  ],
                ),
            ],
          )),
    );
  }
}
