import 'package:chefchaoun_app/Modules/Details/details_screen.dart';
import 'package:chefchaoun_app/Modules/Main/main_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Shared/Network/Remot/end_points.dart';

class WorkSpaces extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (cotext, state) {
        var cubit = AppCubit.get(context);
        return Scaffold(
          floatingActionButton: ChatComponent(),
          appBar: AppBar(
            title: Text(
              getLang(context).workspaces,
              style: Theme.of(context).textTheme.headline1,
            ),
            centerTitle: true,
            leading: backScreen(context: context),
          ),
          body: Padding(
            padding: const EdgeInsets.all(10.0),
            child: GridView.count(
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 10.0,
              crossAxisSpacing: 10.0,
              childAspectRatio: 1 / 1.4,
              children: List.generate(
                cubit.homeModel!.workSpace!.workspaces.length,
                (index) => buildItem(
                  date: '',
                  isWorkShop: false,
                  //todo there is one image and i wanna make it list of images
                  imageUrl: BASE_URL_IMAGES_UPLOADS +
                      WORKSPACE_PATH +
                      cubit.homeModel!.workSpace!.workspaces[index].image![0]
                          .toString(),
                  name: cubit.language == 'ar'
                      ? cubit.homeModel!.workSpace!.workspaces[index].title_ar
                          .toString()
                      : cubit.homeModel!.workSpace!.workspaces[index].title
                          .toString(),
                  price: double.parse(
                      cubit.homeModel!.workSpace!.workspaces[index].price!),
                  context: context,
                  cubit: cubit,
                  navigate: DetailsScreen(
                    images: cubit.homeModel!.workSpace!
                        .workspaces[index].image!,
                    id: cubit.homeModel!.workSpace!.workspaces[index].id!,
                    cover: cubit.homeModel!.workSpace!.workspaces[index].image
                        .toString(),
                    name: cubit.language == 'ar'
                        ? cubit.homeModel!.workSpace!.workspaces[index].title_ar
                            .toString()
                        : cubit.homeModel!.workSpace!.workspaces[index].title
                            .toString(),
                    location_lng: 31.2104169,
                    location_lat: 30.0333066,
                    description: cubit.language == 'ar'
                        ? cubit
                            .homeModel!.workSpace!.workspaces[index].content_ar
                            .toString()
                        : cubit.homeModel!.workSpace!.workspaces[index].content
                            .toString(),
                    price: double.parse(
                        cubit.homeModel!.workSpace!.workspaces[index].price!),
                    isCourse: false,
                    isTrip: false,
                    isWorkshop: false,
                    area: double.parse(
                        cubit.homeModel!.workSpace!.workspaces[index].area!),
                    capacity: int.parse(cubit
                        .homeModel!.workSpace!.workspaces[index].capacity!),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
