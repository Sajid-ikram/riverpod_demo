import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../app_routes.dart';
import '../colors.dart';
import '../navigation_models.dart';
import 'button.dart';
import 'custom_app_bar.dart';
import 'custom_scaffold.dart';

class CustomSuccessScreen extends ConsumerWidget {
  const CustomSuccessScreen({
    required this.model,
    Key? key,
  }) : super(key: key);

  ///```
  ///final CustomSuccessScreenModel model;
  ///```

  // static const String routeName = '/custom_success';
  final CustomSuccessScreenArguments model;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Widget? navWidget = model.widgetOnContinuePressed;
    return CustomScaffold(
      appBar: const CustomAppBar(
        showBackButton: false,
      ),
      bottomNavigationBar: CustomBnbElevatedButton(
          analyticsEventName: model.analyticsEventName,
          onPressed: model.onContinuePressed ??
              (navWidget == null
                  ? () => Navigator.popUntil(context, (route) => route.isFirst)
                  : () => AppRoutes(context).push(navWidget)),
          // Navigator.pushNamedAndRemoveUntil(
          //       context,
          //       model.routeOnContinuePressed!,
          //       (route) => false,
          //       arguments: model.arguments,
          //     ),
          text: model.buttonText),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            model.title,
            style: Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 20.0),
          Text(
            model.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Expanded(
            child: Center(
              child: CustomCircularIcon(
                  icon: Icons.check_rounded, onPressed: () {}),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomCircularIcon extends StatelessWidget {
  const CustomCircularIcon({
    Key? key,
    this.icon = Icons.more_horiz,
    this.onPressed,
    this.backgroundColor = AppColors.primary,
    this.iconColor,
  }) : super(key: key);
  final IconData? icon;
  final void Function()? onPressed;
  final Color? iconColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: backgroundColor,
        ),
        child: Icon(
          icon,
          size: 35,
          color: iconColor,
        ),
      ),
    );
  }
}