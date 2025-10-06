import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Share/colors.dart';

Row privacyTerms() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Center(
        child: Text(
          '© 2025 Finz Group, Inc. ',
          style: TextStyle(color: Colors.grey, fontSize: 10),
        ),
      ),
      Center(
        child: Text(
          'Privacy Terms',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 10,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    ],
  );
}