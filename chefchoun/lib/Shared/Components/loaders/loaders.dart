import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class Loaders {
  static EasyLoading easyLoading = EasyLoading();

  static void startLoading(context) {
    EasyLoading.instance
      ..displayDuration = const Duration(milliseconds: 2000)
      ..indicatorType = EasyLoadingIndicatorType.spinningCircle
      ..indicatorColor = Colors.white
      ..loadingStyle = EasyLoadingStyle.light
      ..indicatorSize = 45.0
      ..radius = 10.0
      // ..backgroundColor = Colors.black
      ..maskColor = Colors.black.withOpacity(0.5)
      ..userInteractions = false
      ..dismissOnTap = false;
    EasyLoading.show(
      maskType: EasyLoadingMaskType.custom,
      indicator: const CircularProgressIndicator(
        color: primaryColor,
      ),
    );
  }

  static void endLoading(context) {
    EasyLoading.dismiss();
  }
}
