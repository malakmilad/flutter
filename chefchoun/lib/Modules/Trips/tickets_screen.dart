import 'package:chefchaoun_app/Modules/Trips/ticket_details_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Shared/Network/Remot/end_points.dart';
import '../../models/tickets/tickets.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({Key? key}) : super(key: key);

  @override
  _TicketsScreenState createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  @override
  void initState() {
    super.initState();
    if (TOKEN != null) {
      AppCubit.get(context).getTickets(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return cubit.ticketModels != null
            ? cubit.ticketModels!.tickets.isNotEmpty
                ? ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(10.0),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => buildTicketItem(
                      ticket: cubit.ticketModels!.tickets[index],
                      serial: cubit.ticketModels!.tickets[index].serial!,
                      tripId: cubit.ticketModels!.tickets[index].tripId!,
                      cubit: cubit,
                      context: context,
                      ticketImage: BASE_URL_IMAGES_UPLOADS +
                          TRIPE_PATH +
                          cubit.ticketModels!.tickets[index].image!,
                      ticketName: cubit.language == 'ar'
                          ? cubit.ticketModels!.tickets[index].titleAr!
                          : cubit.ticketModels!.tickets[index].title!,
                      ticketPrice:
                          cubit.ticketModels!.tickets[index].price.toString(),
                      ticketTime: "",
                    ),
                    separatorBuilder: (context, index) => SizedBox(
                      height: heightResponsive(
                        context,
                        55.0,
                      ),
                    ),
                    itemCount: cubit.ticketModels!.tickets.length,
                  )
                : Center(child: Text(getLang(context).no_tickets))
            : Center(child: CircularProgressIndicator());
        // return TOKEN == null
        //     ? LoginFirst(cubit)
        //     : cubit.loadingTicket
        //         ? Center(
        //             child: CircularProgressIndicator(),
        //           )
        //         : !cubit.ifThereTicket
        //             ? Container(
        //                 width: double.infinity,
        //                 child: Column(
        //                   mainAxisAlignment: MainAxisAlignment.center,
        //                   crossAxisAlignment: CrossAxisAlignment.center,
        //                   children: [Text(getLang(context).no_tickets)],
        //                 ),
        //               )
        //             : cubit.ticketModels!.tickets.isNotEmpty
        //                 ? ListView.separated(
        //                     physics: const BouncingScrollPhysics(),
        //                     padding: const EdgeInsets.all(10.0),
        //                     shrinkWrap: true,
        //                     itemBuilder: (context, index) => buildTicketItem(
        //                       serial:
        //                           cubit.ticketModels!.tickets[index].serial!,
        //                       tripId:
        //                           cubit.ticketModels!.tickets[index].trip_id!,
        //                       cubit: cubit,
        //                       context: context,
        //                       ticketImage:
        //                           cubit.ticketModels!.tickets[index].image!,
        //                       ticketName: cubit.language == 'ar'
        //                           ? cubit.ticketModels!.tickets[index].title_ar!
        //                           : cubit.ticketModels!.tickets[index].title!,
        //                       ticketPrice: cubit
        //                           .ticketModels!.tickets[index].price
        //                           .toString(),
        //                       ticketTime: "",
        //                     ),
        //                     separatorBuilder: (context, index) => SizedBox(
        //                       height: heightResponsive(
        //                         context,
        //                         55.0,
        //                       ),
        //                     ),
        //                     itemCount: cubit.ticketModels!.tickets.length,
        //                   )
        //                 : Center(
        //                     child: Text(
        //                       getLang(context).no_tickets,
        //                       style: Theme.of(context).textTheme.bodyText1,
        //                     ),
        //                   );
      },
    );
  }
}

Widget buildTicketItem({
  required AppCubit cubit,
  required BuildContext context,
  required String ticketName,
  required String ticketPrice,
  required String ticketTime,
  required String ticketImage,
  required String tripId,
  required String serial,
  TicketModel? ticket,
}) =>
    GestureDetector(
      onTap: () {
        navigateTo(
          context,
          TicketDerailsScreen(tripId: tripId, serial: serial, ticket: ticket),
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
        child: Row(
          children: [
            Container(
              width: widthResponsive(
                context,
                2.0,
              ),
              height: heightResponsive(
                context,
                5.0,
              ),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  25.0,
                ),
              ),
              child: cacheNetworkImage(
                imageUrl: ticketImage,
                imageFit: BoxFit.cover,
              ),
            ),
            SizedBox(
              width: widthResponsive(
                context,
                25.0,
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    ticketName,
                    style: Theme.of(context).textTheme.headline1!,
                  ),
                  Text(
                    "$ticketPrice ${getLang(context).unit}",
                    style: Theme.of(context).textTheme.subtitle1!,
                  ),
                  Text(ticketTime,
                      style: Theme.of(context).textTheme.subtitle1),
                ],
              ),
            ),
          ],
        ),
      ),
    );
