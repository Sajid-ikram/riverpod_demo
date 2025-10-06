import 'dart:developer';

import 'package:flutter/material.dart';

import '../colors.dart';

class CustomSwitchListTile extends StatelessWidget {
  const CustomSwitchListTile(
      {Key? key,
      required this.value,
      required this.title,
      this.onChanged,
      this.isDense = false,
      this.visible = true})
      : super(key: key);

  final bool value;
  final String title;
  final void Function(bool)? onChanged;
  final bool isDense;
  final bool visible;
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visible,
      child: SwitchListTile.adaptive(
          dense: isDense,
          activeColor: AppColors.primary,
          inactiveTrackColor: AppColors.greyE0,
          title: Text(title,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.white)),
          contentPadding: const EdgeInsets.all(0),
          value: value,
          onChanged: onChanged ??
              (bool value) {
                log('ignoring switch change');
              }),
    );
  }
}
