import 'package:chat/models/message_model.dart';
import 'package:flutter/material.dart';

class Chat2Widget extends StatelessWidget {
  Chat2Widget({super.key, required this.messageModel});
  MessageModel messageModel;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(left: 16, top: 16, right: 16),
        decoration: const BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomLeft: Radius.circular(32),
          ),
        ),
        child: Text(
          messageModel.body!,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
