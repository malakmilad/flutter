import 'dart:ui';

import 'package:chefchaoun_app/Modules/Details/details_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                cubit.loadingHome
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : cubit.homeModel != null
                        ? ListView.separated(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (context, index) => buildTripItem(
                              startDate: cubit
                                  .homeModel!.trips!.trips[index].start!
                                  .split(' ')[0],
                              index: index,
                              cubit: cubit,
                              context: context,
                              tripImage: cubit
                                  .homeModel!.trips!.trips[index].image
                                  .toString(),
                              tripName: cubit.language == 'ar'
                                  ? cubit
                                      .homeModel!.trips!.trips[index].title_ar
                                      .toString()
                                  : cubit.homeModel!.trips!.trips[index].title
                                      .toString(),
                              tripDescription: cubit.language == 'ar'
                                  ? cubit
                                      .homeModel!.trips!.trips[index].content_ar
                                      .toString()
                                  : cubit.homeModel!.trips!.trips[index].content
                                      .toString(),
                              tripPrice: double.parse(
                                  cubit.homeModel!.trips!.trips[index].price!),
                            ),
                            separatorBuilder: (context, index) => SizedBox(
                              height: heightResponsive(
                                context,
                                55.0,
                              ),
                            ),
                            itemCount: cubit.homeModel!.trips!.trips.length,
                          )
                        : Center(
                            child: Text(
                              getLang(context).no_home,
                              style: Theme.of(context).textTheme.bodyText1,
                            ),
                          ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget buildTripItem({
  required AppCubit cubit,
  required int index,
  required BuildContext context,
  required String tripImage,
  required String tripName,
  required String tripDescription,
  required String startDate,
  required double tripPrice,
}) =>
    GestureDetector(
      onTap: () {
        navigateTo(
          context,
          DetailsScreen(
            id: cubit.homeModel!.trips!.trips[index].id!,
            cover: cubit.homeModel!.trips!.trips[index].image.toString(),
            name: cubit.language == 'ar'
                ? cubit.homeModel!.trips!.trips[index].title_ar.toString()
                : cubit.homeModel!.trips!.trips[index].title.toString(),
            location_lat:
                double.parse(cubit.homeModel!.trips!.trips[index].lat!),
            location_lng:
                double.parse(cubit.homeModel!.trips!.trips[index].lng!),
            description: cubit.language == 'ar'
                ? cubit.homeModel!.trips!.trips[index].content_ar.toString()
                : cubit.homeModel!.trips!.trips[index].content.toString(),
            price: double.parse(cubit.homeModel!.trips!.trips[index].price!),
            isCourse: false,
            isTrip: true,
            isWorkshop: false,
            gallery: cubit.homeModel!.trips!.trips[index].gallery,
            startDate: cubit.formatDate(
                dateString:
                    cubit.homeModel!.trips!.trips[index].start!.toString()),
            endDate: cubit.formatDate(
                dateString:
                    cubit.homeModel!.trips!.trips[index].end!.toString()),
            area: 0,
            capacity: 0,
          ),
        );
      },
      child: Container(
        height: 310,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            25.0,
          ),
          color: cubit.isDark ? Colors.black38 : Colors.grey[100],
        ),
        padding: const EdgeInsets.all(
          10.0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  width: double.infinity,
                  height: 220,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      25.0,
                    ),
                  ),
                  child: cacheNetworkImage(
                    imageUrl: tripImage,
                    imageFit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                tripName,
                style: Theme.of(context).textTheme.headline1,
              ),
            ),
          ],
        ),
      ),
    );
