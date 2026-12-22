import 'package:chefchaoun_app/Modules/Messages/chat_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainMessageScreen extends StatelessWidget {
  const MainMessageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      AppCubit.get(context).getCoursesChats();
      AppCubit.get(context).getTripsChats();
      //AppCubit.get(context).getUsers(chatType: 'courses', id: '6',);
      return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return DefaultTabController(
            length: 2,
            child: Scaffold(
              appBar: AppBar(
                title: Text(getLang(context).messages),
                centerTitle: true,
                leading: backScreen(context: context),
                bottom: TabBar(
                  tabs: [
                    Tab(
                      child: Text(
                        getLang(context).courses,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                    Tab(
                      child: Text(
                        getLang(context).trips,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                  ],
                ),
              ),
              body: Padding(
                padding: const EdgeInsets.all(10.0),
                child: TabBarView(
                  children: [
                    cubit.getCoursesChatsLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : cubit.coursesChats.isNotEmpty
                            ? ListView.separated(
                                physics: const BouncingScrollPhysics(),
                                itemBuilder: (context, index) => buildChatItem(
                                  context,
                                  BASE_URL_IMAGES_UPLOADS +
                                      'course/' +
                                      cubit.coursesChats[index].image!,
                                  cubit.language == 'ar'
                                      ? cubit.coursesChats[index].title_ar!
                                      : cubit.coursesChats[index].title!,
                                  cubit.coursesChats[index].id!,
                                  'courses',
                                ),
                                separatorBuilder: (context, index) =>
                                    const Divider(),
                                itemCount: cubit.coursesChats.length,
                              )
                            : Center(
                                child: Text(
                                  getLang(context).no_courses_chat,
                                  style: Theme.of(context).textTheme.bodyText1,
                                ),
                              ),
                    cubit.getTripsChatsLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : cubit.tripsChats.isNotEmpty
                            ? ListView.separated(
                                physics: const BouncingScrollPhysics(),
                                itemBuilder: (context, index) => buildChatItem(
                                  context,
                                  BASE_URL_IMAGES_UPLOADS +
                                      TRIPE_PATH +
                                      cubit.tripsChats[index].image!,
                                  cubit.language == 'ar'
                                      ? cubit.tripsChats[index].title_ar!
                                      : cubit.tripsChats[index].title!,
                                  cubit.tripsChats[index].id!,
                                  'trips',
                                ),
                                separatorBuilder: (context, index) =>
                                    const Divider(),
                                itemCount: cubit.tripsChats.length,
                              )
                            : Center(
                                child: Text(
                                  getLang(context).no_trips_chat,
                                  style: Theme.of(context).textTheme.bodyText1,
                                ),
                              ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }
}

Widget buildChatItem(
  BuildContext context,
  String userImage,
  String userName,
  int id,
  String chatType,
) =>
    InkWell(
      onTap: () {
        navigateTo(
          context,
          ChatScreen(
            groupCover: userImage,
            groupName: userName,
            chatId: id,
            chatType: chatType,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 35.0,
              backgroundImage: NetworkImage(
                userImage,
              ),
            ),
            SizedBox(
              width: widthResponsive(
                context,
                17.0,
              ),
            ),
            Text(
              userName,
              style: Theme.of(context).textTheme.bodyText1,
            ),
          ],
        ),
      ),
    );
