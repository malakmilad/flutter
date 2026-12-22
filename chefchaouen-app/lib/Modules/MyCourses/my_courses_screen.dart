import 'package:cached_network_image/cached_network_image.dart';
import 'package:chefchaoun_app/Modules/MyCourseContent/my_course_content.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCoursesScreen extends StatelessWidget {
  const MyCoursesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(
              getLang(context).my_courses,
            ),
            centerTitle: true,
            leading: backScreen(context: context),
          ),
          body: ListView.separated(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(10.0),
            itemBuilder: (context, index) =>
                buildMyCourseItem(context: context, cubit: cubit),
            separatorBuilder: (context, index) => const SizedBox(
              height: 15,
            ),
            itemCount: 10,
          ),
        );
      },
    );
  }
}
/*navigateTo(
          context,
          const MyCourseContent(),
        );*/
Widget buildMyCourseItem({required context, required AppCubit cubit}) =>
    GestureDetector(
      onTap: () {
        navigateTo(
          context,
          const MyCourseContent(),
        );
      },
      child: Container(
        width: widthResponsive(
          context,
          1.0,
        ),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: cubit.isDark ? Colors.black38 : Colors.grey[100],
        ),
        padding: const EdgeInsets.all(
          5.0,
        ),
        child: SizedBox(
          height: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CachedNetworkImage(
                imageUrl:
                    "https://image.freepik.com/free-photo/colleagues-studying-together-exam_23-2149038437.jpg",
                width: 100,
                height: 100,
              ),
              SizedBox(
                width: widthResponsive(
                  context,
                  10.0,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "name",
                    style: Theme.of(context)
                        .textTheme
                        .headline1!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "duration",
                    style: Theme.of(context).textTheme.subtitle1,
                  ),
                ],
              ),
              SizedBox(
                width: widthResponsive(
                  context,
                  2.8,
                ),
              ),
              Expanded(
                flex: 1,
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.arrow_forward_ios,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
