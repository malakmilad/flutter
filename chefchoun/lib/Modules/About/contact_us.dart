import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      AppCubit.get(context).getAbout();
      return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return Scaffold(
            floatingActionButton: ChatComponent(),
            appBar: AppBar(
              title: Text(getLang(context).contact_us,
                  style: Theme.of(context).textTheme.headline1),
              centerTitle: true,
              leading: backScreen(context: context),
            ),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Image.asset(
                    "assets/images/logo.png",
                    width: MediaQuery.of(context).size.width / 2,
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      40.0,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () async {
                          String location =
                              'https://www.google.com/maps/place/Chefchaoun/@30.0343284,31.2162761,17z/data=!3m1!4b1!4m5!3m4!1s0x145846d5f247ec27:0x97a97e15a729813b!8m2!3d30.0343376!4d31.216236';
                          try {
                            bool launched =
                                await launch(location, forceSafariVC: false);

                            if (!launched) {
                              await launch(location, forceSafariVC: false);
                            }
                          } catch (e) {
                            await launch(location, forceSafariVC: false);
                          }
                        },
                        icon: Icon(
                          Icons.location_searching_outlined,
                          size: 24,
                        ),
                        iconSize: 40,
                      ),
                      Expanded(
                        child: Container(
                          child: Text(
                            getLang(context).location_c,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodyText1!
                                .copyWith(fontSize: 15),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () async {
                          String webSite = 'https://chefchaoun.com/';
                          try {
                            bool launched =
                                await launch(webSite, forceSafariVC: false);

                            if (!launched) {
                              await launch(webSite, forceSafariVC: false);
                            }
                          } catch (e) {
                            await launch(webSite, forceSafariVC: false);
                          }
                        },
                        icon: SvgPicture.asset(
                          "assets/icons/web.svg",
                          color: primaryColor,
                          semanticsLabel: 'website',
                        ),
                        iconSize: 40,
                      ),
                      Expanded(
                        child: Container(
                          child: Text(
                            "https://chefchaoun.com/",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodyText1!
                                .copyWith(fontSize: 15),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () async {
                          try {
                            bool launched = await launch("tel://+201064114225");

                            if (!launched) {
                              await launch("tel://+201064114225");
                            }
                          } catch (e) {
                            await launch("tel://+201064114225");
                          }
                        },
                        icon: Icon(
                          Icons.phone,
                          size: 20,
                        ),
                        iconSize: 40,
                      ),
                      Expanded(
                        child: Container(
                          child: Text(
                            '00201064114225',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodyText1!
                                .copyWith(fontSize: 15),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                    Text(
                      getLang(context).social_media,
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                    )
                  ]),
                  SizedBox(
                    height: 25,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          String faceBoockUrl =
                              'https://www.facebook.com/ChefchaounCo/';
                          try {
                            bool launched = await launch(faceBoockUrl,
                                forceSafariVC: false);

                            if (!launched) {
                              await launch(faceBoockUrl, forceSafariVC: false);
                            }
                          } catch (e) {
                            await launch(faceBoockUrl, forceSafariVC: false);
                          }
                        },
                        child: Image(
                          image: AssetImage('assets/images/facebook.png'),
                          width: heightResponsive(context, 20),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          String insta =
                              'https://www.instagram.com/chefchaoun_co/';
                          try {
                            bool launched =
                                await launch(insta, forceSafariVC: false);

                            if (!launched) {
                              await launch(insta, forceSafariVC: false);
                            }
                          } catch (e) {
                            await launch(insta, forceSafariVC: false);
                          }
                        },
                        child: Image(
                          image: AssetImage('assets/images/instagram.png'),
                          width: heightResponsive(context, 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
