import 'package:flutter/material.dart';

const primaryColor = Color(0xFFEEEEEE);
const logo = 'assets/images/34-349149_wordpress-logo-png.png';
const headColor = Colors.black;
//!woocommerce api integration key//
const Consumer_key = 'ck_e1bae48ef76e4ea62d206e85bd90bf822cd2e11a';
const Consumer_secret = 'cs_9cbeeb415444df2b25eacd5ce153364e45e25014';
//!-----------------------------------------/
const emailPattern = r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
    r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
    r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
    r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
    r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
    r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
    r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
String? validateEmail(String? value) {
  final regex = RegExp(emailPattern);

  if (value == null || value.isEmpty) {
    return 'Email is required';
  } else if (!regex.hasMatch(value)) {
    return 'Invalid email address';
  }

  return null;
}

const passwordPattern =
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
String? validatePassword(String? value) {
  final regex = RegExp(passwordPattern);
  if (value == null || value.isEmpty) {
    return 'Password is required';
  } else if (!regex.hasMatch(value)) {
    return 'Password weak';
  }
  return null;
}
