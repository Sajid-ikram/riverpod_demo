import 'package:flutter/material.dart';

import '../constants.dart';

class CustomAmountRichText extends StatelessWidget {
  const CustomAmountRichText({
    Key? key,
    required this.pence,
    required this.pound,
  }) : super(key: key);
  final String pence;
  final String pound;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
          style: Theme.of(context).textTheme.displayLarge,
          children: <TextSpan>[
            const TextSpan(text: '${AppConstants.currencySymbol} '),
            TextSpan(
              text: '$pound.',
              style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    fontSize: 36.0,
                  ),
            ),
            TextSpan(
              text: pence,
            )
          ]),
    );
  }
}
