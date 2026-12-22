 import 'package:flutter/material.dart';
import 'package:payment/core/utils/styles.dart';

AppBar navbar({required String title}) {
    return AppBar(
      leading: const Icon(
        Icons.arrow_back,
        color: Colors.black,
      ),
      centerTitle: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: Styles.style25,
      ),
    );
  }