import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PhoneNumberInputField extends StatelessWidget {
  final Function(String)? onChanged;
  final TextEditingController? controller;
  const PhoneNumberInputField({
    Key? key,
    this.onChanged,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      scrollPadding: const EdgeInsets.only(bottom: 200),
      keyboardType: TextInputType.phone,
      controller: controller,
      // keyboardType: const TextInputType.numberWithOptions(signed: true),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(11),
      ],
      onChanged: onChanged,
      decoration: const InputDecoration(
        prefixIcon: SizedBox(
          width: 78.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('🇺🇸'),
              SizedBox(width: 4.0),
              Text(
                '+1',
                style: TextStyle(
                  fontFamily: "Inter",
                  fontSize: 17.0,
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
      style: const TextStyle(
        fontFamily: "Inter",
        fontSize: 17.0,
        fontWeight: FontWeight.normal,
        color: Colors.white,
      ),
    );
  }
}
