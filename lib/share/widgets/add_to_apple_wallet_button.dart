import 'package:flutter/material.dart';

import 'rounded_container.dart';

class AddToAppleWallet extends StatelessWidget {
  const AddToAppleWallet({super.key, this.onTap});
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: RoundedContainer(
        height: 55,
        backgroundColor: Colors.black,
        border: Border.all(
          color: Colors.white,
          width: 0.7,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 26.0,
              child: Image.asset('assets/images/card/apple_wallet.png'),
            ),
            const SizedBox(width: 8.0),
            const Text(
              'Add to Apple wallet',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
