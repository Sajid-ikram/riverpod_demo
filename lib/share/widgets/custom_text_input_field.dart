import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.title,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.onTap,
    this.decoration,
    this.validator,
    this.prefixText,
    this.inputFormatters,
    this.onChanged,
    this.isPassword = false,
  });

  final TextEditingController controller;
  final String title;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Future<void> Function()? onTap;
  final InputDecoration? decoration;
  final String? Function(String?)? validator;
  final String? prefixText;
  final List<TextInputFormatter>? inputFormatters;
  final Function(String)? onChanged;
  final bool isPassword;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final suffixIcon = widget.isPassword
        ? IconButton(
      icon: Icon(
        _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: Colors.white,
      ),
      onPressed: _toggleVisibility,
    )
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 8.0),
        TextFormField(
          onChanged: widget.onChanged,
          validator: (value) => widget.validator?.call(value),
          inputFormatters: widget.inputFormatters,
          onTap: widget.onTap,
          controller: widget.controller,
          autofocus: true,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          obscureText: widget.isPassword ? _obscureText : false,
          style: const TextStyle(
            fontSize: 17.0,
            fontWeight: FontWeight.normal,
            color: Colors.white,
          ),
          decoration: InputDecoration(
            prefixText: '    ${widget.prefixText ?? ''}  ',
            prefixStyle: const TextStyle(color: Colors.white),
            suffixIcon: suffixIcon,
            errorMaxLines: 1,
            errorStyle: const TextStyle(
              color: Color(0xffFF8552),
              fontSize: 13.0,
              fontWeight: FontWeight.w500,
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Color(0xffFF8552)),
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
        ),
      ],
    );
  }
}
