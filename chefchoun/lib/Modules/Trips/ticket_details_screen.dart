import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:chefchaoun_app/models/tickets/tickets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../Shared/Network/Remot/end_points.dart';
import '../../Shared/Style/theme.dart';

class TicketDerailsScreen extends StatefulWidget {
  final String tripId;
  final String serial;
  final TicketModel? ticket;

  const TicketDerailsScreen({
    Key? key,
    required this.tripId,
    required this.serial,
    this.ticket,
  }) : super(key: key);

  @override
  State<TicketDerailsScreen> createState() => _TicketDerailsScreenState();
}

class _TicketDerailsScreenState extends State<TicketDerailsScreen> {
  int index = -1;

  @override
  void initState() {
    super.initState();
    index =
        AppCubit.get(context).getTripId(int.parse(widget.tripId.toString()));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Directionality(
          textDirection: TextDirection.ltr,
          child: Scaffold(
            floatingActionButton: ChatComponent(),
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: cubit.language == 'ar'
                    ? [
                        Image(
                          height: 35,
                          image: AssetImage('assets/images/logo3.png'),
                        ),
                        SizedBox(
                          width: 25,
                        ),
                        Image(
                          height: 35,
                          image: AssetImage('assets/images/logo2.png'),
                        ),
                      ]
                    : [
                        Image(
                          height: 35,
                          image: AssetImage('assets/images/logo2.png'),
                        ),
                        SizedBox(
                          width: 25,
                        ),
                        Image(
                          height: 35,
                          image: AssetImage('assets/images/logo3.png'),
                        ),
                      ],
              ),
              leading: Padding(
                padding: const EdgeInsets.all(6.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: CircleAvatar(
                    child: Container(
                      child: const Icon(Icons.arrow_back),
                    ),
                  ),
                ),
              ),
            ),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20
                  // 20.0,
                  ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // SizedBox(
                  //   height: heightResponsive(
                  //     context,
                  //     50.0,
                  //   ),
                  // ),
                  const MySeparator(
                    height: 2,
                    color: Colors.grey,
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      50.0,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Trip Name : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue),
                                ),
                                Expanded(
                                  child: Text(
                                    "${widget.ticket!.title}",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  "Trip Date : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue),
                                ),
                                Text(
                                  "${intl.DateFormat('dd-MM-yyyy').format(DateTime.parse(cubit.homeModel!.trips!.trips[cubit.getTripId(int.parse(widget.tripId))].created_at.toString()))}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      CircleAvatar(
                        backgroundImage: NetworkImage(
                            cubit.homeModel!.trips!.trips[index].image!),
                        maxRadius: 50,
                        minRadius: 50,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      QrImageView(
                        data: "${widget.ticket!.qrcode}",
                        version: QrVersions.auto,
                        size: 100.0,
                      ),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Name : ",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                              Text(
                                "${NAME}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                "Phone : ",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                              Text(
                                "${PHONENUMBER}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                "Gathering Time : ",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                              Text(
                                "${intl.DateFormat('dd-MM-yyyy kk:mm').format(DateTime.parse(cubit.homeModel!.trips!.trips[cubit.getTripId(int.parse(widget.tripId))].gatheringTime!))}",

                                // "${intl.DateFormat('yyyy-MM-dd – kk:mm').}",
                                // "${DateTime.parse(cubit.homeModel!.trips!.trips[cubit.getTripId(int.parse(widget.tripId))].gatheringTime!).day} - ${DateTime.parse(cubit.homeModel!.trips!.trips[cubit.getTripId(int.parse(widget.tripId))].gatheringTime!).month} - ${DateTime.parse(cubit.homeModel!.trips!.trips[cubit.getTripId(int.parse(widget.tripId))].gatheringTime!).year}    ${DateTime.parse(cubit.homeModel!.trips!.trips[cubit.getTripId(int.parse(widget.tripId))].gatheringTime!)}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                "Departure Time : ",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                              Text(
                                "${intl.DateFormat('dd-MM-yyyy kk:mm').format(DateTime.parse(cubit.homeModel!.trips!.trips[cubit.getTripId(int.parse(widget.tripId))].leavingTime!))}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      50.0,
                    ),
                  ),
                  const MySeparator(
                    height: 2,
                    color: Colors.grey,
                  ),
                  // Text(
                  //   cubit.language == 'ar'
                  //       ? cubit.homeModel!.trips!.trips[index].title_ar!
                  //       : cubit.homeModel!.trips!.trips[index].title!,
                  //   maxLines: 1,
                  //   overflow: TextOverflow.ellipsis,
                  //   style: Theme.of(context).textTheme.headline1!.copyWith(
                  //         fontSize: 18.0,
                  //       ),
                  // ),
                  // Text(
                  //   "${cubit.homeModel!.trips!.trips[index].price} ${getLang(context).unit}",
                  //   style: Theme.of(context)
                  //       .textTheme
                  //       .headline1!
                  //       .copyWith(fontSize: 23.0, color: Colors.green),
                  // ),
                  // Container(
                  //   width: double.infinity,
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.center,
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       SizedBox(
                  //         height: heightResponsive(
                  //           context,
                  //           40.0,
                  //         ),
                  //       ),
                  //       Row(
                  //         children: [
                  //           SizedBox(
                  //             width: MediaQuery.of(context).size.width / 5,
                  //           ),
                  //           const Icon(
                  //             Icons.access_time_outlined,
                  //           ),
                  //           SizedBox(
                  //             width: widthResponsive(
                  //               context,
                  //               30.0,
                  //             ),
                  //           ),
                  //           Text(
                  //             '${getLang(context).from} ' +
                  //                 cubit.homeModel!.trips!.trips[index].start!,
                  //             textAlign: TextAlign.center,
                  //             style: Theme.of(context).textTheme.subtitle1,
                  //           ),
                  //         ],
                  //       ),
                  //       SizedBox(
                  //         height: heightResponsive(
                  //           context,
                  //           40.0,
                  //         ),
                  //       ),
                  //       Row(
                  //         children: [
                  //           SizedBox(
                  //             width: MediaQuery.of(context).size.width / 5,
                  //           ),
                  //           const Icon(
                  //             Icons.access_time_outlined,
                  //           ),
                  //           SizedBox(
                  //             width: widthResponsive(
                  //               context,
                  //               30.0,
                  //             ),
                  //           ),
                  //           Text(
                  //             '${getLang(context).to} ' +
                  //                 cubit.homeModel!.trips!.trips[index].end!,
                  //             style: Theme.of(context).textTheme.subtitle1,
                  //           ),
                  //         ],
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // SizedBox(
                  //   height: heightResponsive(
                  //     context,
                  //     25.0,
                  //   ),
                  // ),
                  // const MySeparator(
                  //   color: Colors.grey,
                  // ),
                  // SizedBox(
                  //   height: heightResponsive(
                  //     context,
                  //     15.0,
                  //   ),
                  // ),
                  // Align(
                  //   alignment: Alignment.center,
                  //   child: Text(
                  //     "SERIAL NUMBER",
                  //     style: Theme.of(context).textTheme.headline1!.copyWith(
                  //           color: Colors.grey,
                  //           fontSize: 30.0,
                  //         ),
                  //   ),
                  // ),
                  // SizedBox(
                  //   height: 10,
                  // ),
                  // Align(
                  //   alignment: Alignment.center,
                  //   child: Text(
                  //     widget.serial,
                  //     style: Theme.of(context).textTheme.headline1!.copyWith(
                  //           fontSize: 30.0,
                  //         ),
                  //   ),
                  // ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      25.0,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.warning_rounded,
                        size: 25,
                        color: Colors.red,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "This QR code helps us to check in faster, please keep it ready when you access the bus.",
                          maxLines: 3,
                          overflow: TextOverflow.visible,
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  GestureDetector(
                    onTap: () async {
                      String location = 'https://goo.gl/maps/EtB5YvSgnVVGWsUw5';
                      try {
                        bool launched =
                            await launch(location, forceSafariVC: false);

                        if (!launched) {
                          await launch(location, forceSafariVC: false);
                        }
                      } catch (e) {
                        await launch(location, forceSafariVC: false);
                      }
                    },
                    child: Image.asset(
                      "assets/images/map_ticket.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      25.0,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 25,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Location: Horrya school beside mobile station - Charle De Gaulle street - Dokki - Giza.",
                          style: TextStyle(
                              color: primaryColor, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.label_important,
                        size: 25,
                        color: Colors.black,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Important Notes",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: heightResponsive(
                      context,
                      50.0,
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 15,
                        color: Colors.black,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Please be at  the meeting point 15 minutes prior the departure.",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      50.0,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 15,
                        color: Colors.black,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Your ticket expires after departure time in case you miss the bus and not refundable.",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      50.0,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 15,
                        color: Colors.black,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Please follow the instructions of the trip tour leader.",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      50.0,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 15,
                        color: Colors.black,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Don’t forget to bring your national ID or passport.",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      50.0,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 15,
                        color: Colors.black,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Make sure you have your snacks, water and suitable clothes.",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      50.0,
                    ),
                  ),
                  Container(
                    alignment: getLang(context).localeName == "en"
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Text(
                      "Have a nice trip",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: primaryColor),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
