import 'package:flutter/material.dart';
import '../constants.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({
    Key? key,
    required this.error,
    this.onRetry,
  }) : super(key: key);
  final Object error;
  final void Function()? onRetry;
  @override
  Widget build(BuildContext context) {
    String errorMessage = AppConstants.generalError;
    /*if (error is SessionExpireExpection) {
      if (LocalStorage.getUserType() != UserType.authorised) {
        errorMessage = 'Session expired';
      } else {
        errorMessage = '';
      }
    }*/
    errorMessage = '';
    return errorMessage.isNotEmpty
        ? GestureDetector(
            onTap: onRetry,
            child: Center(
              child: Text(
                '$errorMessage\nTap to retry',
                textAlign: TextAlign.center,
              ),
            ))
        : Container();
  }
}
