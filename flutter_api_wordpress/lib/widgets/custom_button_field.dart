import 'package:flutter/material.dart';

class CustomButtonField extends StatelessWidget {
  const CustomButtonField({
    super.key,
    required this.buttonText,
    required this.onTap,
  });
  final String? buttonText;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(25),
        ),
        width: double.infinity,
        height: 40,
        child: Center(
          child: Text(
            buttonText!.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
