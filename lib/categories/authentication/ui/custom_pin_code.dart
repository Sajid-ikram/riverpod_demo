import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../Share/colors.dart';

class CustomPinCode extends StatefulWidget {
  const CustomPinCode({super.key, required this.textEditingController});
  final TextEditingController textEditingController;

  @override
  State<CustomPinCode> createState() => _CustomPinCodeState();
}

class _CustomPinCodeState extends State<CustomPinCode> {
  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      // focusNode: _focusNode,
      autoFocus: true,

      backgroundColor: AppColors.transparent,
      appContext: context,
      length: 6,
      blinkWhenObscuring: true,
      animationType: AnimationType.fade,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],

      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(5),
        fieldHeight: 45,
        fieldWidth: 45,
        activeFillColor: AppColors.black1c,
        inactiveColor: AppColors.black1c,
        inactiveFillColor: AppColors.black1c,
        selectedFillColor: AppColors.black1c,
        selectedColor: AppColors.black1c,
        activeColor: AppColors.black1c,
      ),
      pastedTextStyle: const TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      cursorColor: Colors.white,
      animationDuration: const Duration(milliseconds: 300),
      enableActiveFill: true,
      controller: widget.textEditingController,
      keyboardType: TextInputType.number,

      beforeTextPaste: (text) {
        debugPrint("Allowing to paste $text");
        //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
        //but you can show anything you want here, like your pop up saying wrong paste format or etc
        return true;
      },
    );
  }
}
