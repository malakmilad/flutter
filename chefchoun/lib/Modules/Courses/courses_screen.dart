import 'dart:ui';

import 'package:chefchaoun_app/Modules/Details/details_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoursesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Scaffold(
          floatingActionButton: ChatComponent(),
          appBar: AppBar(
            title: Text(
              getLang(context).courses,
            ),
            centerTitle: true,
            leading: backScreen(
              context: context,
            ),
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => buildCourseItem(
                      id: 1,
                      cubit: cubit,
                      context: context,
                      courseImage:
                          "https://img.freepik.com/free-photo/everyone-is-smiling-listens-group-people-business-conference-modern-classroom-daytime_146671-16288.jpg?size=338&ext=jpg",
                      courseName: "Course Name",
                      courseDescription: "Course Description",
                      coursePrice: 50.0,
                    ),
                    separatorBuilder: (context, index) => SizedBox(
                      height: heightResponsive(
                        context,
                        55.0,
                      ),
                    ),
                    itemCount: 5,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget buildCourseItem({
  required AppCubit cubit,
  required BuildContext context,
  required String courseImage,
  required int id,
  required String courseName,
  required String courseDescription,
  required double coursePrice,
}) =>
    GestureDetector(
      onTap: () {
        navigateTo(
          context,
          DetailsScreen(
            id: id,
            cover: 'sd',
            name: "Course Name",
            location_lng: 31.2104169,
            location_lat: 30.0333066,
            description:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
            price: 50.0,
            isCourse: true,
            isTrip: false,
            isWorkshop: false,
            area: 0,
            capacity: 0,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            25.0,
          ),
          color: cubit.isDark ? Colors.black38 : Colors.grey[100],
        ),
        padding: const EdgeInsets.all(
          5.0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  width: double.infinity,
                  height: heightResponsive(
                    context,
                    2.5,
                  ),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      25.0,
                    ),
                  ),
                  child: cacheNetworkImage(
                    imageUrl: courseImage,
                    imageFit: BoxFit.cover,
                  ),
                ),
                Row(
                  children: [
                    SizedBox(
                      width: widthResponsive(context, 15.0),
                    ),
                    Column(
                      children: [
                        SizedBox(
                          height: heightResponsive(context, 35.0),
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
                                  "$coursePrice\$",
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
            SizedBox(
              height: heightResponsive(context, 30.0),
            ),
            Text(
              courseName,
              style: Theme.of(context).textTheme.headline1,
            ),
            SizedBox(
              height: heightResponsive(context, 40.0),
            ),
            Text(
              courseDescription,
              style: Theme.of(context).textTheme.subtitle1!.copyWith(
                    fontSize: 17.0,
                  ),
            ),
            SizedBox(
              height: heightResponsive(context, 40.0),
            ),
          ],
        ),
      ),
    );
