import 'package:chefchaoun_app/Modules/Home/home_screen.dart';
import 'package:chefchaoun_app/Modules/Login_Register/login_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Local/cache_helper.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:introduction_screen/introduction_screen.dart';

class OnBoardingScreen extends StatefulWidget {
  @override
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(BuildContext context) {
    CacheHelper.saveData(key: 'onBoarding', value: true).then((value) {
      if (value) {
        navigateAndFinish(
          context,
          HomeScreen(),
        );
      }
    });
  }

  // Widget _buildFullscrenImage() {
  //   return Image.asset(
  //     'assets/images/onBoarding2.png',
  //     fit: BoxFit.cover,
  //     height: double.infinity,
  //     width: double.infinity,
  //     alignment: Alignment.center,
  //   );
  // }

  Widget _buildImage(String assetName) {
    return Image.asset(
      'assets/images/$assetName.png',
      height: MediaQuery.of(context).size.height * .8,
      width: MediaQuery.of(context).size.width,
      // fit: BoxFit.fitWidth,
    );
  }

  @override
  Widget build(BuildContext context) {
    var pageDecoration = PageDecoration(
        // titleTextStyle: Theme.of(context)
        //     .textTheme
        //     .headline1!
        //     .copyWith(fontSize: 28.0, fontWeight: FontWeight.w700),
        // bodyTextStyle:
        //     Theme.of(context).textTheme.bodyText1!.copyWith(fontSize: 19.0),
        pageColor:
            AppCubit.get(context).isDark ? darkBackGroundColor : Colors.white,
        imagePadding: EdgeInsets.zero,
        imageAlignment: Alignment.center);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return IntroductionScreen(
          key: introKey,
          pages: [
            PageViewModel(
              title: '',
              bodyWidget: _buildImage('onBoarding1'),
              decoration: pageDecoration,
            ),
            PageViewModel(
              title: '',
              bodyWidget: _buildImage('onBoarding2'),
              decoration: pageDecoration,
            ),
            PageViewModel(
              title: '',
              bodyWidget: _buildImage('onBoarding3'),
              decoration: pageDecoration,
            ),
            PageViewModel(
              title: '',
              bodyWidget: _buildImage('onBoarding4'),
              decoration: pageDecoration,
            ),
          ],
          onDone: () {
            _onIntroEnd(context);
          },
          showSkipButton: true,
          nextFlex: 0,
          skip: Text(
            getLang(context).skip,
            style: TextStyle(
              color:
                  AppCubit.get(context).isDark ? secondaryColor : primaryColor,
            ),
          ),
          next: Icon(
            Icons.arrow_forward_ios,
            color: AppCubit.get(context).isDark ? secondaryColor : primaryColor,
          ),
          done: Text(
            getLang(context).done,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color:
                  AppCubit.get(context).isDark ? secondaryColor : primaryColor,
            ),
          ),
          curve: Curves.fastLinearToSlowEaseIn,
          controlsMargin: const EdgeInsets.all(16),
          controlsPadding: kIsWeb
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
          dotsDecorator: DotsDecorator(
            activeColor:
                AppCubit.get(context).isDark ? secondaryColor : primaryColor,
            size: const Size(10.0, 10.0),
            color: const Color(0xFFBDBDBD),
            activeSize: const Size(22.0, 10.0),
            activeShape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(25.0)),
            ),
          ),
        );
      },
    );
  }
}
