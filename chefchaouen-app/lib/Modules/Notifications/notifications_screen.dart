import 'package:chefchaoun_app/Modules/Login_Register/login_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:chefchaoun_app/models/notifications/notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AppCubit()
        ..getNotifications()
        ..notificationsSetRead(),
      child: BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return Scaffold(
            floatingActionButton: ChatComponent(),
            appBar: AppBar(
              leading: backScreen(context: context),
              title: Text(
                getLang(context).notifications,
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 22.0,
                    ),
              ),
            ),
            body: TOKEN == null
                ? LoginFirst(cubit)
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: cubit.loadingNotify
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : cubit.notifyModels == null
                            ? Center(
                                child: Text(getLang(context).not_available),
                              )
                            : Column(
                                children: [
                                  Expanded(
                                    child: ListView.separated(
                                      physics: const BouncingScrollPhysics(),
                                      itemBuilder: (context, index) =>
                                          buildNotificationItem(
                                              context: context,
                                              notifyModel: cubit
                                                  .notifyModels!.notify[index],
                                              cubit: cubit),
                                      separatorBuilder: (context, index) =>
                                          const Divider(
                                        endIndent: 10.0,
                                        indent: 10.0,
                                      ),
                                      itemCount:
                                          cubit.notifyModels!.notify.length,
                                    ),
                                  )
                                ],
                              ),
                  ),
          );
        },
      ),
    );
  }
}

Widget buildNotificationItem(
        {required BuildContext context,
        required NotifyModel notifyModel,
        required AppCubit cubit}) =>
    Container(
      color: notifyModel.isread == '1' ? Colors.white : Colors.grey[100],
      child: ListTile(
        onTap: () {},
        leading: Padding(
          padding: const EdgeInsets.all(3.0),
          child: Container(
            width: 50.0,
            height: 50.0,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                50.0,
              ),
            ),
            child: const Icon(
              Icons.notifications_active_outlined,
              color: primaryColor,
              size: 35,
            ),
          ),
        ),
        title: Text(
          cubit.language == 'ar' ? notifyModel.title_ar! : notifyModel.title!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.headline1!.copyWith(
                fontSize: 15.0,
              ),
        ),
        trailing: Text(
          notifyModel.created_at.toString().split(' ')[0],
          style: Theme.of(context).textTheme.caption,
        ),
        subtitle: Text(
          cubit.language == 'ar'
              ? notifyModel.content_ar!
              : notifyModel.content!,
          style: Theme.of(context).textTheme.bodyText1!.copyWith(),
        ),
      ),
    );
