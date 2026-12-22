import 'package:cached_network_image/cached_network_image.dart';
import 'package:chefchaoun_app/Modules/About/about_screen.dart';
import 'package:chefchaoun_app/Modules/About/contact_us.dart';
import 'package:chefchaoun_app/Modules/Login_Register/login_screen.dart';
import 'package:chefchaoun_app/Modules/Messages/main_messages_screen.dart';
import 'package:chefchaoun_app/Modules/MyPoint/my_point_screen.dart';
import 'package:chefchaoun_app/Modules/MyProfile/my_profile_screen.dart';
import 'package:chefchaoun_app/Modules/Trips/trips_main_screen.dart';
import 'package:chefchaoun_app/Modules/Trips/trips_screen.dart';
import 'package:chefchaoun_app/Modules/Workshops/workshops_screen.dart';
import 'package:chefchaoun_app/Modules/Workspaces/workspaces_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: heightResponsive(
              context,
              8.0,
            ),
            padding: const EdgeInsets.all(10.0),
            margin: const EdgeInsetsDirectional.only(top: 35),
            color: TOKEN == null ? Colors.white : primaryColor,
            child: Row(
              children: [
                if (TOKEN == null)
                  Row(
                    children: [
                      Image(image: AssetImage('assets/images/logo.png'))
                    ],
                  ),
                if (TOKEN != null)
                  CachedNetworkImage(
                    imageUrl: BASE_URL_IMAGES_UPLOADS + USERS_PATH + IMAGE!,
                    imageBuilder: (context, imageProvider) => Container(
                      width: 80.0,
                      height: 80.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: imageProvider, fit: BoxFit.cover),
                      ),
                    ),
                    placeholder: (context, url) => CircularProgressIndicator(
                      color: cubit.isDark ? secondaryColor : primaryColor,
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                if (TOKEN != null)
                  SizedBox(
                    width: widthResponsive(
                      context,
                      20.0,
                    ),
                  ),
                if (TOKEN != null)
                  Text(
                    NAME!,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.caption!.copyWith(
                        color: cubit.isDark ? primaryColor : Colors.white,
                        fontSize: 18),
                  ),
              ],
            ),
          ),
          if (TOKEN != null)
            ListTile(
              leading: Icon(
                Icons.perm_identity,
                color: cubit.isDark ? secondaryColor : primaryColor,
              ),
              title: Text(
                getLang(context).profile,
                style: Theme.of(context).textTheme.headline1,
              ),
              onTap: () {
                Navigator.pop(context);
                navigateTo(
                  context,
                  const MyProfileScreen(),
                );
              },
            ),
          if (TOKEN != null)
            ListTile(
              leading: Icon(
                Icons.control_point,
                color: cubit.isDark ? secondaryColor : primaryColor,
              ),
              title: Text(
                getLang(context).point,
                style: Theme.of(context).textTheme.headline1,
              ),
              onTap: () {
                Navigator.pop(context);
                navigateTo(
                  context,
                  MyPointScreen(),
                );
              },
            ),
          ListTile(
            leading: Icon(
              Icons.language,
              color: cubit.isDark ? secondaryColor : primaryColor,
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  getLang(context).language,
                  style: Theme.of(context).textTheme.headline1,
                ),
                LangSwitch(
                  cubit,
                ),
              ],
            ),
            onTap: () {},
          ),

          // if (TOKEN != null)
          //   ListTile(
          //     leading: Icon(
          //       Icons.message,
          //       color: cubit.isDark ? secondaryColor : primaryColor,
          //     ),
          //     title: Text(
          //       getLang(context).messages,
          //       style: Theme.of(context).textTheme.headline1,
          //     ),
          //     onTap: () {
          //       Navigator.pop(context);
          //       navigateTo(
          //         context,
          //         const MainMessageScreen(),
          //       );
          //     },
          //   ),
          if (TOKEN == null)
            ListTile(
              leading: Icon(
                Icons.login,
                color: cubit.isDark ? secondaryColor : primaryColor,
              ),
              title: Text(
                getLang(context).login,
                style: Theme.of(context).textTheme.headline1,
              ),
              onTap: () {
                Navigator.pop(context);
                navigateTo(
                  context,
                  LoginScreen(),
                );
              },
            ),
          ListTile(
            leading: Icon(
              Icons.trip_origin,
              color: cubit.isDark ? secondaryColor : primaryColor,
            ),
            title: Text(
              getLang(context).trips,
              style: Theme.of(context).textTheme.headline1,
            ),
            onTap: () {
              Navigator.pop(context);
              cubit.changeBottom(1, context);
            },
          ),
          ListTile(
            leading: Icon(
              Icons.wallet_travel_outlined,
              color: cubit.isDark ? secondaryColor : primaryColor,
            ),
            title: Text(
              getLang(context).workspaces,
              style: Theme.of(context).textTheme.headline1,
            ),
            onTap: () {
              Navigator.pop(context);
              navigateTo(
                context,
                WorkSpaces(),
              );
            },
          ),
          ListTile(
            leading: Icon(
              Icons.group_work_outlined,
              color: cubit.isDark ? secondaryColor : primaryColor,
            ),
            title: Text(
              getLang(context).work_shops,
              style: Theme.of(context).textTheme.headline1,
            ),
            onTap: () {
              Navigator.pop(context);
              navigateTo(
                context,
                WorkShops(),
              );
            },
          ),

          // ListTile(
          //   leading: Icon(
          //     Icons.audiotrack_outlined,
          //     color: cubit.isDark ? secondaryColor : primaryColor,
          //   ),
          //   title: Text(
          //     getLang(context).studio,
          //     style: Theme.of(context).textTheme.headline1,
          //   ),
          //   onTap: () {
          //     Navigator.pop(context);
          //     navigateTo(
          //       context,
          //       StudioScreen(),
          //     );
          //   },
          // ),
          ListTile(
            leading: Icon(
              Icons.info_outline,
              color: cubit.isDark ? secondaryColor : primaryColor,
            ),
            title: Text(
              getLang(context).about_place,
              style: Theme.of(context).textTheme.headline1,
            ),
            onTap: () {
              Navigator.pop(context);
              navigateTo(
                context,
                AboutScreen(),
              );
            },
          ),
          ListTile(
            leading: Icon(
              Icons.contact_support_outlined,
              color: cubit.isDark ? secondaryColor : primaryColor,
            ),
            title: Text(
              getLang(context).contact_us,
              style: Theme.of(context).textTheme.headline1!.copyWith(),
            ),
            onTap: () {
              Navigator.pop(context);
              navigateTo(
                context,
                ContactUsScreen(),
              );
            },
          ),
        ],
      ),
    );
  }
}
