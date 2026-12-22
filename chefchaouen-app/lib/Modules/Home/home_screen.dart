import 'package:chefchaoun_app/Modules/Notifications/notifications_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Components/custom_drawer.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/dio_helper.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Shared/Network/Notification/NotificationsManager.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _drawerKey = GlobalKey();
  int numberNotificationsUnread = 0;

  void notificationsUnread() {
    if (TOKEN != null) {
      Map<String, dynamic> data = {"token": TOKEN, "user_id": int.parse(ID!)};
      DioHelper.postData(
        url: NOTIFICATIONS_NUMBER_UNREAD,
        data: data,
      ).then((value) {
        if (value.data['status']['code'] == 1) {
          numberNotificationsUnread = value.data['response'];
          setState(() {});
        }
      }).catchError((onError) {
        // showToast(text: 'error', state: ToastStates.SUCCESS);
      });
    }
  }

  @override
  void initState() {
    // print(TOKEN);
    // print(ID);
    // print(PHONENUMBER);
    // print(NAME);
    // print(EMAIL);
    //NotificationsManager.setupNotifications(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);

        notificationsUnread();
        return Scaffold(
          key: _drawerKey,
          appBar: AppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: cubit.language == 'ar'
                  ? [
                      Image(
                        height: 35,
                        image: AssetImage('assets/images/logo2.png'),
                      ),
                      Image(
                        height: 35,
                        image: AssetImage('assets/images/logo3.png'),
                      ),
                    ]
                  : [
                      Image(
                        height: 35,
                        image: AssetImage('assets/images/logo3.png'),
                      ),
                      Image(
                        height: 35,
                        image: AssetImage('assets/images/logo2.png'),
                      ),
                    ],
            ),
            actions: [
              IconButton(
                onPressed: () {
                  navigateTo(
                    context,
                    NotificationsScreen(),
                  );
                },
                icon: Icon(
                  Icons.notifications_active_outlined,
                  color: numberNotificationsUnread != 0 ? Colors.red : primaryColor,
                ),
              ),
            ],
          ),
          drawer: CustomDrawer(),
          floatingActionButton: ChatComponent(),
          body: cubit.bottomScreens[cubit.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            elevation: 0.0,
            onTap: (index) {
              if (index == 3) {
                _drawerKey.currentState!.openDrawer();
              } else {
                cubit.changeBottom(index, context);
              }
            },
            currentIndex: cubit.currentIndex,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(
                  Icons.home,
                ),
                label: getLang(context).home,
              ),
              BottomNavigationBarItem(
                icon: const Icon(
                  Icons.widgets_outlined,
                ),
                label: getLang(context).trips,
              ),
              BottomNavigationBarItem(
                icon: const Icon(
                  Icons.people,
                ),
                label: getLang(context).attend,
              ),
              BottomNavigationBarItem(
                icon: const Icon(
                  Icons.more_horiz_outlined,
                ),
                label: getLang(context).more,
              ),
            ],
          ),
        );
      },
    );
  }
}
