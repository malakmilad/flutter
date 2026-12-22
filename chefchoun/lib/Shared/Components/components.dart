import 'dart:io';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:chefchaoun_app/Modules/Login_Register/login_screen.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:url_launcher/url_launcher.dart';

navigateTo(context, widget) {
  return Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => widget,
    ),
  );
}

void navigateAndFinish(context, widget) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (context) => widget,
    ),
    (Route<dynamic> route) => false,
  );
}

double heightResponsive(BuildContext context, double height) {
  return MediaQuery.of(context).size.height / height;
}

double widthResponsive(BuildContext context, double width) {
  return MediaQuery.of(context).size.width / width;
}

AppLocalizations getLang(context) {
  return AppLocalizations.of(context)!;
}

Widget backScreen({
  required BuildContext context,
  Function? function,
}) {
  return Padding(
    padding: const EdgeInsets.all(6.0),
    child: GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
      },
      child: CircleAvatar(
        child: Container(
          child: const Icon(Icons.arrow_back),
        ),
      ),
    ),
  );
}

class LoginFirst extends StatelessWidget {
  var cubit;
  LoginFirst(this.cubit);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            getLang(context).please_login,
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  fontSize: 18.0,
                  color: Colors.grey,
                ),
            textAlign: TextAlign.center,
          ),
          Container(
            width: MediaQuery.of(context).size.width / 2,
            child: defaultButton(
                cubit: cubit,
                function: () {
                  navigateTo(context, LoginScreen());
                },
                text: getLang(context).login),
          )
        ],
      ),
    );
  }
}

class LangSwitch extends StatelessWidget {
  final AppCubit cubit;
  LangSwitch(this.cubit);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widthResponsive(
        context,
        9.0,
      ),
      padding: const EdgeInsets.all(1.0),
      child: DropdownButton<String>(
        dropdownColor: cubit.isDark ? darkBackGroundColor : Colors.white,
        underline: Container(
          height: 0,
        ),
        value: cubit.language,
        //isExpanded: isExpanded,
        items: cubit.languages.map((value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(
              value,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyText1,
              textAlign: TextAlign.start,
            ),
          );
        }).toList(),
        onChanged: (value) async {
          await cubit.changeLanguage(value!);
        },
      ),
    );
  }
}

class ModeSwitch extends StatelessWidget {
  final AppCubit cubit;
  final bool isExpanded;
  ModeSwitch(this.cubit, this.isExpanded);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widthResponsive(
        context,
        3.5,
      ),
      padding: const EdgeInsets.all(1.0),
      child: DropdownButton<String>(
        dropdownColor: cubit.isDark ? darkBackGroundColor : Colors.white,
        underline: Container(
          height: 0,
        ),
        value: cubit.mode,
        isExpanded: isExpanded,
        items: cubit.modes.map((value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(
              value,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyText1,
              textAlign: TextAlign.start,
            ),
          );
        }).toList(),
        onChanged: (value) {
          cubit.switchMode(value!);
        },
      ),
    );
  }
}

///SHOW TOAST
enum ToastStates {
  SUCCESS,
  ERROR,
  WARNING,
}

Color chooseToastColor(ToastStates state) {
  Color color;
  switch (state) {
    case ToastStates.SUCCESS:
      color = Colors.green;
      break;
    case ToastStates.ERROR:
      color = Colors.red;
      break;
    case ToastStates.WARNING:
      color = Colors.yellow;
      break;
  }
  return color;
}

void showToast({required String text, required ToastStates state}) =>
    Fluttertoast.showToast(
      msg: text,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 5,
      backgroundColor: chooseToastColor(state),
      textColor: Colors.white,
      fontSize: 16.0,
    );

///END TOAST

cacheNetworkImage({
  required String imageUrl,
  double? imageHeight,
  double? imageWidth,
  BoxFit? imageFit = BoxFit.cover,
}) =>
    CachedNetworkImage(
      placeholder: (context, i) => const Center(
        child: CircularProgressIndicator(),
      ),
      height: imageHeight,
      width: imageWidth,
      imageUrl: imageUrl,
      fit: imageFit,
    );

Widget defaultFormField({
  required AppCubit cubit,
  bool isPassword = false,
  required TextEditingController controller,
  required TextInputType type,
  Function? onSubmit,
  Function? onChange,
  Function? onTap,
  required String validateMsg,
  required String label,
  IconData? prefix,
  IconData? suffix,
  Function? suffixPressed,
  bool isClickable = true,
}) {
  return TextFormField(
    enabled: isClickable,
    obscureText: isPassword,
    controller: controller,
    keyboardType: type,
    onFieldSubmitted: (s) {
      onSubmit!(s);
    },
    onChanged: (s) {
      if (onChange != null) {
        onChange(s);
      }
    },
    onTap: () {
      if (onTap != null) {
        onTap();
      }
    },
    validator: (value) {
      if (value!.isEmpty) {
        return validateMsg;
      }
      return null;
    },
    decoration: InputDecoration(
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: cubit.isDark ? secondaryColor : primaryColor,
        ),
      ),
      labelText: label,
      prefixIcon: prefix != null
          ? Icon(
              prefix,
            )
          : null,
      suffixIcon: suffix != null
          ? IconButton(
              onPressed: () {
                suffixPressed!();
              },
              icon: Icon(
                suffix,
              ),
            )
          : null,
      border: const OutlineInputBorder(),
    ),
  );
}

Widget defaultButton({
  required AppCubit cubit,
  double width = double.infinity,
  bool isUpperCase = true,
  double radius = 3.0,
  Color? buttonColor,
  required Function function,
  required String text,
}) {
  return SizedBox(
    width: width,
    child: MaterialButton(
      onPressed: () {
        function();
      },
      color: buttonColor != null
          ? buttonColor
          : cubit.isDark
              ? secondaryColor
              : primaryColor,
      child: Text(
        isUpperCase ? text.toUpperCase() : text,
        style: TextStyle(
          color: cubit.isDark ? Colors.black : Colors.white,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      height: 50.0,
    ),
  );
}

class CirclePic extends StatelessWidget {
  double widthPic = 100;
  double heightPic = 100;
  String image = '';
  bool fromNetwork = false;

  CirclePic({
    required double iWidthPic,
    required double iHeightPic,
    required String iImage,
    required bool iFromNetwork,
  }) {
    image = iImage;
    widthPic = iWidthPic;
    heightPic = iHeightPic;
    fromNetwork = iFromNetwork;
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: ClipOval(
          child: fromNetwork
              ? cacheNetworkImage(
                  imageFit: BoxFit.cover,
                  imageWidth: widthPic,
                  imageHeight: heightPic,
                  imageUrl: image,
                )
              : Image(
                  width: widthPic,
                  height: heightPic,
                  fit: BoxFit.cover,
                  image: image != ''
                      ? FileImage(File(image))
                      : const AssetImage('assets/images/img1.png')
                          as ImageProvider,
                ),
        ),
      ),
      radius: 50,
    );
  }
}

Widget buildRoomItem({
  required AppCubit cubit,
  required BuildContext context,
  required String roomName,
  required String roomPrice,
  required String content,
  required String roomImage,
}) =>
    Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          25.0,
        ),
        color: cubit.isDark ? Colors.black38 : Colors.grey[100],
      ),
      padding: const EdgeInsets.all(
        5.0,
      ),
      child: Row(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  width: widthResponsive(
                    context,
                    2.0,
                  ),
                  height: heightResponsive(
                    context,
                    4.0,
                  ),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      25.0,
                    ),
                  ),
                  child: cacheNetworkImage(
                    imageUrl: roomImage,
                    imageFit: BoxFit.cover,
                  ),
                ),
                Row(
                  children: [
                    SizedBox(
                      width: widthResponsive(context, 20.0),
                    ),
                    Column(
                      children: [
                        SizedBox(
                          height: heightResponsive(context, 50.0),
                        ),
                        ClipRect(
                          child: BackdropFilter(
                            filter:
                                ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                            child: Container(
                              width: widthResponsive(
                                context,
                                5.0,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  5.0,
                                ),
                                color: Colors.grey.shade200.withOpacity(0.5),
                              ),
                              child: Center(
                                child: Text(
                                  "$roomPrice ${getLang(context).unit}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .subtitle1!
                                      .copyWith(
                                          fontSize: 17.0, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            width: widthResponsive(
              context,
              25.0,
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  roomName,
                  style: Theme.of(context).textTheme.headline1,
                ),
                Html(
                  data: """${content}""",
                ),
              ],
            ),
          ),
        ],
      ),
    );

Future<void> openMap(BuildContext context, double lat, double lng) async {
  MapsLauncher.launchCoordinates(lat, lng);
}

void openWhatsApp() async {
  var whatsappPhone = "+201110734449";
  var whatsappURl_android =
      "whatsapp://send?phone=" + whatsappPhone + "&text=hello";
  var whatappURL_ios =
      "https://wa.me/$whatsappPhone?text=${Uri.parse("hello")}";
  if (Platform.isIOS) {
    await launch(whatappURL_ios, forceSafariVC: false);
  } else {
    await launch(whatsappURl_android);
  }
}

class TextEditorForPhoneVerify extends StatelessWidget {
  final TextEditingController code;
  FocusNode focus;
  var function;

  TextEditorForPhoneVerify(this.code, this.focus, this.function);

  @override
  Widget build(BuildContext context) {
    return TextField(
        textAlign: TextAlign.center,
        keyboardType:
            TextInputType.numberWithOptions(decimal: true, signed: true),
        controller: this.code,
        maxLength: 1,
        onChanged: (value) {
          function(value);
        },
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
        ],
        focusNode: focus,
        cursorColor: Theme.of(context).primaryColor,
        decoration: InputDecoration(
          hintText: "",
          counterText: '',
          border: OutlineInputBorder(borderSide: BorderSide.none),
        ));
  }
}

class MySeparator extends StatelessWidget {
  final double height;
  final Color color;
  const MySeparator({this.height = 1, this.color = Colors.black});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        final dashWidth = 10.0;
        final dashHeight = height;
        final dashCount = (boxWidth / (2 * dashWidth)).floor();
        return Flex(
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: dashHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color),
              ),
            );
          }),
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
        );
      },
    );
  }
}

class ChatComponent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Color(0xff3b5998),
      ),
      child: Center(
        child: GestureDetector(
          onTap: () async {
            String faceBoockUrl = 'http://m.me/ChefchaounCo';
            try {
              bool launched = await launch(faceBoockUrl, forceSafariVC: false);

              if (!launched) {
                await launch(faceBoockUrl, forceSafariVC: false);
              }
            } catch (e) {
              await launch(faceBoockUrl, forceSafariVC: false);
            }
          },
          child: FaIcon(
            FontAwesomeIcons.facebookMessenger,
            size: 45,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
