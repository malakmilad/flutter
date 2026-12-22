import 'dart:async';
import 'package:chefchaoun_app/Layouts/on_boarding_screen.dart';
import 'package:chefchaoun_app/Modules/Home/home_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';

import '../Shared/Cubit/cubit.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 2),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => TOKEN != null ? HomeScreen() : OnBoardingScreen(),
          ),
        );
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage("assets/images/logo.png"), context);
    precacheImage(const AssetImage("assets/images/login_logo.png"), context);
    precacheImage(const AssetImage("assets/images/onBoarding1.jpg"), context);
    precacheImage(const AssetImage("assets/images/onBoarding2.jpg"), context);
    precacheImage(const AssetImage("assets/images/onBoarding3.jpg"), context);
    precacheImage(const AssetImage("assets/images/onBoarding4.jpg"), context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: widthResponsive(
              context,
              1.2,
            ),
            height: heightResponsive(
              context,
              2.5,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25.0),
            ),
            padding: const EdgeInsets.all(
              13.0,
            ),
            child: const Image(
              image: AssetImage(
                "assets/images/logo.png",
              ),
            ),
          ),
          SizedBox(
            height: heightResponsive(
              context,
              10.0,
            ),
          ),
          Text(
            getLang(context).loading,
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  color: Colors.black,
                ),
          ),
          SizedBox(
            height: heightResponsive(
              context,
              60.0,
            ),
          ),
          const CircularProgressIndicator(
            color: primaryColor,
          ),
        ],
      ),
    );
  }
}
