import 'package:flutter/material.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({
    super.key,
    required this.onOkPressed,
    required this.title,
    required this.content,
  });
  final Function onOkPressed;
  final String? title;
  final String? content;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title!),
      content: Text(content!),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onOkPressed();
          },
          child: const Text('OK'),
        ),
      ],
    );
  }
}
