import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

ThemeData lightTheme = ThemeData(
  dialogTheme: const DialogTheme(
    backgroundColor: Colors.white,
    contentTextStyle: TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.normal,
      color: Colors.black,
    ),
    titleTextStyle: TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
    elevation: 20.0,
  ),
  canvasColor: Colors.white,
  dividerColor: Colors.black26,
  primarySwatch: primarySwatchColor,
  appBarTheme: const AppBarTheme(
    titleSpacing: 20.0,
    iconTheme: IconThemeData(
      color: primaryColor,
    ),
    backgroundColor: Colors.white,
    elevation: 0.0,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: primaryColor,
      statusBarIconBrightness: Brightness.light,
    ),
    titleTextStyle: TextStyle(
      color: primaryColor,
      fontSize: 20.0,
      fontWeight: FontWeight.bold,
    ),
  ),
  iconTheme: const IconThemeData(
    color: primaryColor,
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    selectedItemColor: primaryColor,
    elevation: 15.0,
    unselectedItemColor: Colors.grey,
    backgroundColor: Colors.white,
  ),
  textTheme: const TextTheme(
    headline1: TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.w800,
      color: Colors.black,
    ),
    bodyText1: TextStyle(
      fontSize: 15.0,
      fontWeight: FontWeight.normal,
      color: Colors.black,
    ),
    subtitle1: TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w800,
      color: Colors.grey,
      height: 1.3,
    ),
    caption: TextStyle(
      fontSize: 13.0,
      color: Colors.grey,
    ),
  ),
  fontFamily: 'Almarai',
);

ThemeData darkTheme = ThemeData(
  dialogTheme: const DialogTheme(
    backgroundColor: Color(0XFF333739),
    contentTextStyle: TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.normal,
      color: Colors.white,
    ),
    titleTextStyle: TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    elevation: 20.0,
  ),
  dividerColor: Colors.grey[300],
  canvasColor: darkBackGroundColor,
  scaffoldBackgroundColor: darkBackGroundColor,
  primarySwatch: secondarySwatchColor,
  appBarTheme: const AppBarTheme(
    titleSpacing: 20.0,
    iconTheme: IconThemeData(
      color: secondaryColor,
    ),
    backgroundColor: darkBackGroundColor,
    elevation: 0.0,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: darkBackGroundColor,
      statusBarIconBrightness: Brightness.light,
    ),
    titleTextStyle: TextStyle(
      color: secondaryColor,
      fontSize: 20.0,
      fontWeight: FontWeight.bold,
    ),
  ),
  iconTheme: const IconThemeData(
    color: secondaryColor,
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    selectedItemColor: secondaryColor,
    elevation: 20.0,
    unselectedItemColor: Colors.grey,
    backgroundColor: darkBackGroundColor,
  ),
  textTheme: const TextTheme(
    headline1: TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.w800,
      color: Colors.white,
    ),
    bodyText1: TextStyle(
      fontSize: 15.0,
      fontWeight: FontWeight.normal,
      color: Colors.white,
    ),
    subtitle1: TextStyle(
      fontSize: 14.0,
      height: 1.3,
      fontWeight: FontWeight.w800,
      color: Colors.grey,
    ),
    caption: TextStyle(
      fontSize: 13.0,
      color: Colors.grey,
    ),
  ),
  fontFamily: 'Almarai',
);
