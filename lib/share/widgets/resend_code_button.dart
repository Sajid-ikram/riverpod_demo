import 'package:flutter/material.dart';

import 'generic_loading_animation.dart';

class ResendCodeButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;
  final String text;
  final String analyticsEventName;
  const ResendCodeButton({
    required this.onPressed,
    required this.isLoading,
    Key? key,
    this.text = 'Resend code',
    required this.analyticsEventName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 170.0,
      child: TextButton(
        onPressed: () {
         // AnalyicsService.logEvent(analyticsEventName);
          onPressed.call();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 4.0),
              child: SizedBox(
                height: 25,
                width: 25,
                child: isLoading
                    ? const GenericLoadingAnimation(
                        color: Color(0xFFC4C4C4),
                        strokeWidth: 2.0,
                        width: 16,
                        height: 16,
                      )
                    : const Icon(
                        Icons.refresh,
                        size: 22,
                        color: Color(0xFFC4C4C4),
                      ),
              ),
            ),
            Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
