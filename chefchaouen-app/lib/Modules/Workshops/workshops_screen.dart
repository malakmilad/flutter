import 'package:chefchaoun_app/Modules/Details/details_screen.dart';
import 'package:chefchaoun_app/Modules/Main/main_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkShops extends StatelessWidget {
  const WorkShops({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      AppCubit.get(context).getWorkShops();
      return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (cotext, state) {
          var cubit = AppCubit.get(context);
          return Scaffold(
            floatingActionButton: ChatComponent(),
            appBar: AppBar(
              title: Text(getLang(context).work_shops, style: Theme.of(context).textTheme.headline1),
              centerTitle: true,
              leading: backScreen(context: context),
            ),
            body: state is GetWorkShopsDataLoadingState
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : GridView.count(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(10.0),
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    mainAxisSpacing: 10.0,
                    crossAxisSpacing: 10.0,
                    childAspectRatio: 1 / 1.4,
                    children: List.generate(
                        cubit.workShopModels!.list.length,
                        (index) => buildItem(
                              date: cubit.formatDate(dateString: cubit.workShopModels!.list[index].start.toString()),
                              isWorkShop: true,
                              imageUrl: cubit.workShopModels!.list[index].image.toString(),
                              name: cubit.language == 'ar'
                                  ? cubit.workShopModels!.list[index].titleAr.toString()
                                  : cubit.workShopModels!.list[index].title.toString(),
                              price: 0,
                              context: context,
                              cubit: cubit,
                              navigate: DetailsScreen(
                                startDate:
                                    cubit.formatDate(dateString: cubit.workShopModels!.list[index].start.toString()),
                                id: cubit.workShopModels!.list[index].id!,
                                cover: cubit.workShopModels!.list[index].image.toString(),
                                name: cubit.language == 'ar'
                                    ? cubit.workShopModels!.list[index].titleAr.toString()
                                    : cubit.workShopModels!.list[index].title.toString(),
                                location_lng: 31.2104169,
                                location_lat: 30.0333066,
                                description: cubit.language == 'ar'
                                    ? cubit.workShopModels!.list[index].contentAr.toString()
                                    : cubit.workShopModels!.list[index].content.toString(),
                                price: 0,
                                isCourse: false,
                                isTrip: false,
                                isWorkshop: true,
                                area: 0,
                                capacity: 0,
                              ),
                              // buildItem(
                              //   date:
                              //       cubit.workShopModels!.list[index].start!.toString(),
                              //   isWorkShop: true,
                              //   imageUrl:
                              //       cubit.workShopModels!.list[index].image.toString(),
                              //   name: cubit.language == 'ar'
                              //       ? cubit.workShopModels!.list[index].titleAr
                              //           .toString()
                              //       : cubit.workShopModels!.list[index].title
                              //           .toString(),
                              //   price: 50.0,
                              //   context: context,
                              //   cubit: cubit,
                              //   navigate: DetailsScreen(
                              //     id: cubit.workShopModels!.list[index].id!,
                              //     cover: cubit.workShopModels!.list[index].image
                              //         .toString(),
                              //     name: cubit.language == 'ar'
                              //         ? cubit.workShopModels!.list[index].titleAr
                              //             .toString()
                              //         : cubit.workShopModels!.list[index].title
                              //             .toString(),
                              //     location_lng: 31.2104169,
                              //     location_lat: 30.0333066,
                              //     description: cubit.language == 'ar'
                              //         ? cubit.workShopModels!.list[index].contentAr
                              //             .toString()
                              //         : cubit.workShopModels!.list[index].content
                              //             .toString(),
                              //     price: 50.0,
                              //     isCourse: false,
                              //     isTrip: false,
                              //     isWorkshop: true,
                              //     location: cubit.workShopModels!.list[index].location,
                              //     area: 0,
                              //     capacity: 0,
                              //   ),
                              // ),
                            )),
                  ),
          );
        },
      );
    });
  }
}
