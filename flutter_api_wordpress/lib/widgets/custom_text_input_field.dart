import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/constants.dart';

class CustomTextInputField extends StatelessWidget {
  const CustomTextInputField({
    super.key,
    required this.hintText,
    required this.onChange,
    required this.obsureText,
    required this.validator,
  });
  final Function(String?) validator;
  final String? hintText;
  final Function(String)? onChange;
  final bool? obsureText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obsureText!,
      validator: (String? value) {
        return validator(value);
      },
      style: const TextStyle(
        color: headColor,
        fontStyle: FontStyle.italic,
      ),
      onChanged: onChange,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hintText,
        hintStyle: const TextStyle(
          color: Colors.grey,
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
          ),
        ),
        border: const OutlineInputBorder(
          borderSide: BorderSide(
            color: headColor,
          ),
        ),
      ),
    );
  }
}
