import 'package:carousel_slider/carousel_slider.dart';
import 'package:chefchaoun_app/Models/Slider/slider_model.dart';
import 'package:chefchaoun_app/Modules/Details/details_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Shared/Network/Remot/end_points.dart';

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(10.0),
          child: cubit.loadingHome
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : cubit.homeModel != null
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CarouselSlider(
                          options: CarouselOptions(
                            aspectRatio: 1.4,
                            viewportFraction: 1,
                            enlargeCenterPage: true,
                            autoPlayCurve: Curves.fastOutSlowIn,
                            enableInfiniteScroll: false,
                            autoPlay: true,
                          ),
                          items: getLang(context).localeName == "ar"
                              ? cubit.homeModel!.slider!.sliders
                                  .where((element) => element.title == "ar")
                                  .map((SliderModel slider) {
                                  return Builder(
                                    builder: (BuildContext context) {
                                      return cacheNetworkImage(
                                        imageUrl: slider.file!,
                                        imageFit: BoxFit.fill,
                                      );
                                    },
                                  );
                                }).toList()
                              : cubit.homeModel!.slider!.sliders
                                  .where((element) => element.title == "en")
                                  .map((SliderModel slider) {
                                  return Builder(
                                    builder: (BuildContext context) {
                                      return cacheNetworkImage(
                                        imageUrl: slider.file!,
                                        imageFit: BoxFit.fill,
                                      );
                                    },
                                  );
                                }).toList(),
                        ),
                        SizedBox(
                          height: 18,
                        ),
                        Text(
                          getLang(context).trips,
                          style: Theme.of(context).textTheme.headline1,
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                height: heightResponsive(
                                  context,
                                  4.0,
                                ),
                                child: ListView.separated(
                                  physics: const BouncingScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) => buildItem(
                                    date: '',
                                    isWorkShop: false,
                                    context: context,
                                    cubit: cubit,
                                    name: cubit.language == 'ar'
                                        ? cubit.homeModel!.trips!.trips[index].title_ar.toString()
                                        : cubit.homeModel!.trips!.trips[index].title.toString(),
                                    imageUrl: cubit.homeModel!.trips!.trips[index].image.toString(),
                                    price: double.parse(cubit.homeModel!.trips!.trips[index].price!),
                                    navigate: DetailsScreen(
                                      id: cubit.homeModel!.trips!.trips[index].id!,
                                      cover: cubit.homeModel!.trips!.trips[index].image.toString(),
                                      name: cubit.language == 'ar'
                                          ? cubit.homeModel!.trips!.trips[index].title_ar.toString()
                                          : cubit.homeModel!.trips!.trips[index].title.toString(),
                                      location_lat: double.parse(cubit.homeModel!.trips!.trips[index].lat!),
                                      location_lng: double.parse(cubit.homeModel!.trips!.trips[index].lng!),
                                      description: cubit.language == 'ar'
                                          ? cubit.homeModel!.trips!.trips[index].content_ar.toString()
                                          : cubit.homeModel!.trips!.trips[index].content.toString(),
                                      price: double.parse(
                                        cubit.homeModel!.trips!.trips[index].price!,
                                      ),
                                      isCourse: false,
                                      isTrip: true,
                                      isWorkshop: false,
                                      gallery: cubit.homeModel!.trips!.trips[index].gallery,
                                      startDate:
                                          // cubit.homeModel!.trips!.trips[index].start!.toString(),
                                          cubit.formatDateTime(cubit.homeModel!.trips!.trips[index].start!.toString()),
                                      endDate:
                                          //cubit.homeModel!.trips!.trips[index].end!.toString(),
                                          cubit.formatDateTime(cubit.homeModel!.trips!.trips[index].end!.toString()),
                                      area: 0,
                                      capacity: 0,
                                    ),
                                  ),
                                  separatorBuilder: (context, index) => const SizedBox(
                                    width: 15,
                                  ),
                                  itemCount: cubit.homeModel!.trips!.trips.length,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 18,
                        ),
                        Text(
                          getLang(context).workspaces,
                          style: Theme.of(context).textTheme.headline1,
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                height: heightResponsive(
                                  context,
                                  4.0,
                                ),
                                child: ListView.separated(
                                  physics: const BouncingScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) => buildItem(
                                    date: '',
                                    isWorkShop: false,
                                    imageUrl: BASE_URL_IMAGES_UPLOADS +
                                        WORKSPACE_PATH +
                                        cubit.homeModel!.workSpace!.workspaces[index].image![0].toString(),
                                    name: cubit.language == 'ar'
                                        ? cubit.homeModel!.workSpace!.workspaces[index].title_ar.toString()
                                        : cubit.homeModel!.workSpace!.workspaces[index].title.toString(),
                                    price: double.parse(cubit.homeModel!.workSpace!.workspaces[index].price!),
                                    context: context,
                                    cubit: cubit,
                                    navigate: DetailsScreen(
                                      images: cubit.homeModel!.workSpace!.workspaces[index].image!,
                                      id: cubit.homeModel!.workSpace!.workspaces[index].id!,
                                      cover: cubit.homeModel!.workSpace!.workspaces[index].image.toString(),
                                      name: cubit.language == 'ar'
                                          ? cubit.homeModel!.workSpace!.workspaces[index].title_ar.toString()
                                          : cubit.homeModel!.workSpace!.workspaces[index].title.toString(),
                                      location_lng: 31.2104169,
                                      location_lat: 30.0333066,
                                      description: cubit.language == 'ar'
                                          ? cubit.homeModel!.workSpace!.workspaces[index].content_ar.toString()
                                          : cubit.homeModel!.workSpace!.workspaces[index].content.toString(),
                                      price: double.parse(cubit.homeModel!.workSpace!.workspaces[index].price!),
                                      isCourse: false,
                                      isTrip: false,
                                      isWorkshop: false,
                                      area: double.parse(cubit.homeModel!.workSpace!.workspaces[index].area!),
                                      capacity: int.parse(cubit.homeModel!.workSpace!.workspaces[index].capacity!),
                                    ),
                                  ),
                                  separatorBuilder: (context, index) => const SizedBox(
                                    width: 15,
                                  ),
                                  itemCount: cubit.homeModel!.workSpace!.workspaces.length,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 18,
                        ),
                        Text(
                          getLang(context).work_shops,
                          style: Theme.of(context).textTheme.headline1,
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                height: heightResponsive(
                                  context,
                                  4.0,
                                ),
                                child: ListView.separated(
                                  physics: const BouncingScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) => buildItem(
                                    date: cubit.formatDateWorkShop(
                                        dateString: cubit.workShopModels!.list[index].start.toString()),
                                    isWorkShop: true,
                                    imageUrl: cubit.workShopModels!.list[index].image.toString(),
                                    name: cubit.language == 'ar'
                                        ? cubit.workShopModels!.list[index].titleAr.toString()
                                        : cubit.workShopModels!.list[index].title.toString(),
                                    price: 0,
                                    context: context,
                                    cubit: cubit,
                                    navigate: DetailsScreen(
                                      startDate: cubit.formatDateWorkShop(
                                          dateString: cubit.workShopModels!.list[index].start!.toString()),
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
                                  ),
                                  separatorBuilder: (context, index) => const SizedBox(
                                    width: 15,
                                  ),
                                  itemCount: cubit.workShopModels!.list.length,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Text(
                        //   getLang(context).courses,
                        //   style: Theme.of(context).textTheme.headline1,
                        // ),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: Container(
                        //         padding: const EdgeInsets.all(5),
                        //         height: heightResponsive(
                        //           context,
                        //           5.0,
                        //         ),
                        //         child: ListView.separated(
                        //           physics: const BouncingScrollPhysics(),
                        //           scrollDirection: Axis.horizontal,
                        //           shrinkWrap: true,
                        //           itemBuilder: (context, i) => buildCourseItem(
                        //             cubit: cubit,
                        //             context: context,
                        //             name: cubit.language == 'ar'
                        //                 ? cubit
                        //                     .homeModel!.course!.courses[i].title_ar
                        //                     .toString()
                        //                 : cubit.homeModel!.course!.courses[i].title
                        //                     .toString(),
                        //             price: cubit.homeModel!.course!.courses[i].price
                        //                 .toString(),
                        //             duration: cubit
                        //                     .homeModel!.course!.courses[i].hours
                        //                     .toString() +
                        //                 " Hours",
                        //             image: cubit.homeModel!.course!.courses[i].image
                        //                 .toString(),
                        //             location_lng: 31.2104169,
                        //             location_lat: 30.0333066,
                        //             description: cubit.language == 'ar'
                        //                 ? cubit.homeModel!.course!.courses[i]
                        //                     .content_ar
                        //                     .toString()
                        //                 : cubit
                        //                     .homeModel!.course!.courses[i].content
                        //                     .toString(),
                        //           ),
                        //           separatorBuilder: (context, i) => const SizedBox(
                        //             width: 15,
                        //           ),
                        //           itemCount:
                        //               cubit.homeModel!.course!.courses.length,
                        //         ),
                        //       ),
                        //     )
                        //   ],
                        // ),
                        SizedBox(
                          height: heightResponsive(
                            context,
                            88.0,
                          ),
                        ),
                        // Text(
                        //   getLang(context).farm,
                        //   style: Theme.of(context).textTheme.headline1,
                        // ),
                        // CarouselSlider(
                        //   options: CarouselOptions(
                        //     aspectRatio: 1.4,
                        //     viewportFraction: 1,
                        //     enlargeCenterPage: true,
                        //     autoPlayCurve: Curves.fastOutSlowIn,
                        //     enableInfiniteScroll: false,
                        //     autoPlay: true,
                        //   ),
                        //   items: cubit.homeModel!.slider!.sliders.map((img) {
                        //     return Builder(
                        //       builder: (BuildContext context) {
                        //         return cacheNetworkImage(
                        //           imageUrl: img.file.toString(),
                        //         );
                        //       },
                        //     );
                        //   }).toList(),
                        // ),
                        // SizedBox(
                        //   height: heightResponsive(
                        //     context,
                        //     106.0,
                        //   ),
                        // ),
                        // Text(
                        //   getLang(context).studio,
                        //   style: Theme.of(context).textTheme.headline1,
                        // ),
                        // SizedBox(
                        //   width: double.infinity,
                        //   child: cacheNetworkImage(
                        //     imageUrl: cubit.homeModel!.studio!.studios[0].image
                        //         .toString(),
                        //     imageFit: BoxFit.cover,
                        //   ),
                        // )
                      ],
                    )
                  : Center(
                      child: Text(
                        getLang(context).no_home,
                        style: Theme.of(context).textTheme.bodyText1,
                      ),
                    ),
        );
      },
    );
  }
}

Widget buildItem({
  required BuildContext context,
  required AppCubit cubit,
  required String imageUrl,
  required String name,
  required String date,
  required double price,
  required Widget navigate,
  required bool isWorkShop,
}) =>
    GestureDetector(
      onTap: () {
        navigateTo(
          context,
          navigate,
        );
      },
      child: Container(
        width: widthResponsive(
          context,
          3.5,
        ),
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: cubit.isDark ? Colors.black38 : Colors.grey[100],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: SizedBox(
                width: double.infinity,
                child: cacheNetworkImage(
                  imageUrl: imageUrl,
                  imageFit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              height: heightResponsive(
                context,
                55.0,
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyText1,
              ),
            ),
            if (isWorkShop)
              Expanded(
                flex: 1,
                child: Text(
                  "$date",
                  style: Theme.of(context).textTheme.subtitle1,
                ),
              ),
            if (!isWorkShop)
              Expanded(
                flex: 1,
                child: Text(
                  "$price ${getLang(context).unit}",
                  style: Theme.of(context).textTheme.subtitle1,
                ),
              ),
          ],
        ),
      ),
    );

Widget buildCourseItem({
  required AppCubit cubit,
  required BuildContext context,
  required String image,
  required int id,
  required String duration,
  required String name,
  required String description,
  required String price,
  required double location_lat,
  required double location_lng,
}) =>
    GestureDetector(
      onTap: () {
        navigateTo(
          context,
          DetailsScreen(
            id: id,
            cover: image,
            name: name,
            location_lat: location_lat,
            location_lng: location_lng,
            description: description,
            price: double.parse(price),
            isCourse: true,
            isTrip: false,
            isWorkshop: false,
            area: 0,
            capacity: 0,
          ),
        );
      },
      child: Container(
        width: 250,
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: cubit.isDark ? Colors.black38 : Colors.grey[100],
        ),
        padding: const EdgeInsets.all(1),
        child: SizedBox(
          height: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: CirclePic(
                  iWidthPic: 70,
                  iHeightPic: 70,
                  iImage: image,
                  iFromNetwork: true,
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: Theme.of(context).textTheme.bodyText1!.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      price,
                      style: Theme.of(context).textTheme.subtitle1,
                    ),
                    Text(
                      duration,
                      style: Theme.of(context).textTheme.subtitle1,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
