import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'rounded_container.dart';

class RoundedContainerButton extends ConsumerWidget {
  final String buttonText;
  final VoidCallback onTap;

  ///If [isRestricted] is true, then the button will show restricted alert after tapping
  final bool isRestricted;
  const RoundedContainerButton({
    required this.buttonText,
    required this.onTap,
    this.isRestricted = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        onTap();
        /*if (isRestricted && LocalStorage.isAuthorisedUser()) {
          AppUtils.showOrHideRestrictedAlert(ref);
        } else {
          onTap();
        }*/
      },
      child: RoundedContainer(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(buttonText, style: const TextStyle(color: Colors.white)),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
