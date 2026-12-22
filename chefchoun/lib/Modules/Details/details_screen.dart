import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:chefchaoun_app/Models/Tripe/tripe_model.dart';
import 'package:chefchaoun_app/Modules/WebView/web_view.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:group_button/group_button.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:share/share.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Models/Slider/slider_model.dart';
import '../../Shared/Network/Remot/end_points.dart';

class DetailsScreen extends StatefulWidget {
  final String cover;
  final String name;
  final int id;
  final String? location;
  final double location_lat;
  final double location_lng;
  final String description;
  final double price;
  final int capacity;
  final double area;
  final bool isCourse;
  final bool isTrip;
  final bool isWorkshop;
  final String? startDate;
  final String? endDate;
  final List<GalleryModel>? gallery;
  final List<String>? images;
  const DetailsScreen({
    Key? key,
    required this.id,
    this.images,
    this.gallery,
    this.startDate,
    this.endDate,
    required this.capacity,
    required this.area,
    this.location,
    required this.cover,
    required this.name,
    required this.location_lng,
    required this.location_lat,
    required this.description,
    required this.price,
    required this.isCourse,
    required this.isTrip,
    required this.isWorkshop,
  }) : super(key: key);

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

List<String> paymentMethod = [
  'Vodafone Cash',
  'CIB',
  'Easy Cash',
  'Cash on Chefchaoun',
];

List<int> paymentMethodIndex = [1, 2, 3, 4];

int valuePayment = 0;

class _DetailsScreenState extends State<DetailsScreen> {
  // final VideoPlayerController _controller = VideoPlayerController.asset(
  //   'assets/videos/test.mp4',
  // );
  //
  // @override
  // void initState() {
  //   super.initState();
  //   _controller
  //     ..initialize().then((_) {
  //       // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
  //       setState(() {});
  //     });
  // }

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Scaffold(
          floatingActionButton: ChatComponent(),
          extendBodyBehindAppBar: true,
          backgroundColor: Color.fromARGB(255, 250, 250, 250),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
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
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: [
                        !widget.isWorkshop && !widget.isCourse && !widget.isTrip
                            ? CarouselSlider(
                                options: CarouselOptions(
                                  aspectRatio: 1.4,
                                  viewportFraction: 1,
                                  enlargeCenterPage: true,
                                  autoPlayCurve: Curves.fastOutSlowIn,
                                  enableInfiniteScroll: false,
                                  autoPlay: true,
                                ),
                                items: widget.images!.map((String image) {
                                  return Builder(
                                    builder: (BuildContext context) {
                                      return cacheNetworkImage(
                                        imageUrl: BASE_URL_IMAGES_UPLOADS + WORKSPACE_PATH + image,
                                        imageFit: BoxFit.fill,
                                      );
                                    },
                                  );
                                }).toList(),
                              )
                            : Container(
                                width: double.infinity,
                                height: heightResponsive(
                                  context,
                                  2.8,
                                ),
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(30.0),
                                    bottomRight: Radius.circular(30.0),
                                  ),
                                ),
                                child: CachedNetworkImage(
                                  placeholder: (context, _) => Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  imageUrl: widget.cover,
                                  fit: BoxFit.cover,
                                ),
                              ),
                        Container(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  if (widget.isWorkshop)
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            widget.name,
                                            style: Theme.of(context).textTheme.headline1,
                                          ),
                                        ],
                                      ),
                                    ),
                                  if (!widget.isWorkshop)
                                    Text(
                                      widget.name,
                                      style: Theme.of(context).textTheme.headline1,
                                    ),
                                  Column(
                                    children: [
                                      if (widget.isCourse || widget.isTrip)
                                        Row(
                                          children: [
                                            Text(
                                              "${widget.price} ${getLang(context).unit}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyText1!
                                                  .copyWith(fontWeight: FontWeight.bold, color: Colors.grey),
                                            ),
                                          ],
                                        ),
                                      if (widget.isCourse)
                                        Text(
                                          "Offline",
                                          style: Theme.of(context).textTheme.subtitle1,
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                              if (widget.isCourse)
                                Text(
                                  "Course Instructor Name",
                                  style: Theme.of(context).textTheme.bodyText1,
                                ),
                              if (widget.isCourse)
                                SizedBox(
                                  height: heightResponsive(
                                    context,
                                    100.0,
                                  ),
                                ),
                              if (widget.isTrip || widget.isWorkshop)
                                Column(
                                  children: [
                                    SizedBox(
                                      height: 30,
                                    ),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.access_time_outlined,
                                        ),
                                        SizedBox(
                                          width: widthResponsive(
                                            context,
                                            30.0,
                                          ),
                                        ),
                                        Text(
                                          getLang(context).from + ' ' + widget.startDate!,
                                          style: Theme.of(context).textTheme.subtitle1!.copyWith(color: Colors.blue),
                                        ),
                                      ],
                                    ),
                                    if (widget.isTrip)
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.access_time_outlined,
                                          ),
                                          SizedBox(
                                            width: widthResponsive(
                                              context,
                                              30.0,
                                            ),
                                          ),
                                          Text(
                                            getLang(context).to + ' ' + widget.endDate!,
                                            style: Theme.of(context).textTheme.subtitle1!.copyWith(color: Colors.blue),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              if (widget.isCourse)
                                Row(
                                  children: [
                                    Text(
                                      "5h 30 min. 30 lesson",
                                      style: Theme.of(context).textTheme.bodyText1,
                                    ),
                                    SizedBox(
                                      width: widthResponsive(
                                        context,
                                        30.0,
                                      ),
                                    ),
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                    ),
                                    Text(
                                      "3.2",
                                      style: Theme.of(context).textTheme.bodyText1,
                                    ),
                                  ],
                                ),
                              SizedBox(
                                height: heightResponsive(
                                  context,
                                  40.0,
                                ),
                              ),
                              // Text(
                              //   getLang(context).description,
                              //   style: Theme.of(context).textTheme.headline1,
                              // ),
                              if (!widget.isWorkshop && !widget.isCourse && !widget.isTrip)
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.aspect_ratio_rounded),
                                        SizedBox(width: 8),
                                        Text(
                                          '${getLang(context).area}: ',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyText2!
                                              .copyWith(fontWeight: FontWeight.bold, fontSize: 18),
                                        ),
                                        SizedBox(width: 3),
                                        Text(
                                          '${widget.area} ${getLang(context).m2}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyText2!
                                              .copyWith(color: Colors.grey, fontSize: 18),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.people),
                                        SizedBox(width: 8),
                                        Text(
                                          '${getLang(context).capacity}: ',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyText2!
                                              .copyWith(fontWeight: FontWeight.bold, fontSize: 18),
                                        ),
                                        SizedBox(width: 3),
                                        Text(
                                          '${widget.capacity} ${getLang(context).persons}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyText2!
                                              .copyWith(color: Colors.grey, fontSize: 18),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.price_change_rounded),
                                        SizedBox(width: 8),
                                        Text(
                                          '${getLang(context).price}: ',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyText2!
                                              .copyWith(fontWeight: FontWeight.bold, fontSize: 18),
                                        ),
                                        SizedBox(width: 3),
                                        Text(
                                          widget.price.toString() + ' ' + getLang(context).unit,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyText2!
                                              .copyWith(color: Colors.grey, fontSize: 18),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              Html(data: widget.description),
                              SizedBox(
                                height: heightResponsive(
                                  context,
                                  25.0,
                                ),
                              ),
                              if (widget.isTrip)
                                Text(
                                  getLang(context).images,
                                  style: Theme.of(context).textTheme.headline1,
                                ),
                              if (widget.isTrip)
                                SizedBox(
                                  height: heightResponsive(
                                    context,
                                    40.0,
                                  ),
                                ),
                              if (widget.isTrip)
                                CarouselSlider(
                                  options: CarouselOptions(
                                    aspectRatio: 1.4,
                                    viewportFraction: 1,
                                    enlargeCenterPage: true,
                                    autoPlayCurve: Curves.fastOutSlowIn,
                                    enableInfiniteScroll: false,
                                    autoPlay: true,
                                  ),
                                  items: widget.gallery!.map((img) {
                                    return Builder(
                                      builder: (BuildContext context) {
                                        return cacheNetworkImage(
                                          imageUrl: img.image.toString(),
                                        );
                                      },
                                    );
                                  }).toList(),
                                ),
                              if (!widget.isCourse)
                                SizedBox(
                                  height: heightResponsive(
                                    context,
                                    25.0,
                                  ),
                                ),

                              if (widget.isCourse || widget.isTrip)
                                SizedBox(
                                  height: heightResponsive(
                                    context,
                                    40.0,
                                  ),
                                ),
                              if (widget.isCourse || widget.isTrip || widget.isWorkshop)
                                Text(
                                  getLang(context).payment_method,
                                  style: Theme.of(context).textTheme.headline1,
                                ),

                              if (widget.isCourse || widget.isTrip || widget.isWorkshop)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        children: [
                                          IconButton(
                                            iconSize: 90,
                                            onPressed: () {
                                              paymentDetails(0);
                                            },
                                            icon: Image.asset(
                                              "assets/images/shef.png",
                                            ),
                                            // icon: Image.asset(
                                            //     "assets/images/shef.png")
                                          ),
                                          // Text(
                                          //     getLang(context).payment_chef_etc)
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          IconButton(
                                            iconSize: 90,
                                            onPressed: () {
                                              paymentDetails(1);
                                            },
                                            icon: Image.asset(
                                              "assets/images/vf-cash png.png",
                                            ),
                                          ),
                                          // Text(getLang(context)
                                          //     .payment_vodafone_etc)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              if (widget.isCourse || widget.isTrip || widget.isWorkshop)
                                SizedBox(
                                  height: 40,
                                ),
                              if (widget.isCourse || widget.isTrip || widget.isWorkshop)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        children: [
                                          IconButton(
                                            iconSize: 90,
                                            onPressed: () {
                                              paymentDetails(2);
                                            },
                                            icon: Image.asset(
                                              "assets/images/cib.png",
                                            ),
                                          ),
                                          // Text(getLang(context).payment_cib_etc)
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {
                                                paymentDetails(3);
                                              },
                                              iconSize: 90,
                                              icon: Image.asset("assets/images/easy.png")
                                              // CircleAvatar(
                                              //   radius: 50,
                                              //   backgroundImage: AssetImage(
                                              //     "assets/images/easy.png",
                                              //   ),
                                              // ),
                                              ),
                                          // Text(
                                          //     getLang(context).payment_easy_etc)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                              // Row(
                              //   mainAxisAlignment:
                              //       MainAxisAlignment.spaceAround,
                              //   children: [
                              //     Column(
                              //       children: [
                              //         IconButton(
                              //           iconSize: 90,
                              //           onPressed: () {
                              //             paymentDetails(3);
                              //           },
                              //           icon: CircleAvatar(
                              //             radius: 50,
                              //             backgroundImage: AssetImage(
                              //               "assets/images/easy_cash.png",
                              //             ),
                              //           ),
                              //         ),
                              //       ],
                              //     ),
                              //   ],
                              // ),
                              SizedBox(
                                height: 40,
                              ),
                              if (widget.isWorkshop)
                                defaultButton(
                                    cubit: cubit,
                                    function: () async {
                                      navigateTo(
                                          context,
                                          WebViewPage(
                                            url: 'http://goo.gl/forms/jAh7FT8crc',
                                          ));
                                      return;
                                      // if (TOKEN == null) {
                                      //   showToast(
                                      //       text: getLang(context).please_login,
                                      //       state: ToastStates.SUCCESS);
                                      //   return;
                                      // }
                                      // Alert(
                                      //     context: context,
                                      //     title:
                                      //         getLang(context).choses_Payment,
                                      //     content: Column(
                                      //       children: <Widget>[
                                      //         GroupButton(
                                      //           isRadio: true,
                                      //           onSelected:
                                      //               (index, isSelected) =>
                                      //                   valuePayment = index,
                                      //           buttons: paymentMethod,
                                      //         )
                                      //       ],
                                      //     ),
                                      //     buttons: [
                                      //       DialogButton(
                                      //         color: Colors.transparent,
                                      //         onPressed: () =>
                                      //             Navigator.pop(context),
                                      //         child: Text(
                                      //           getLang(context).cancel,
                                      //           style: const TextStyle(
                                      //               color: Colors.black,
                                      //               fontSize: 20),
                                      //         ),
                                      //       ),
                                      //       DialogButton(
                                      //         color: primaryColor,
                                      //         onPressed: () {
                                      //           Navigator.pop(context);
                                      //           // print(ID);
                                      //           cubit.sendRequest(
                                      //               context,
                                      //               int.parse(ID!),
                                      //               widget.isTrip
                                      //                   ? 1
                                      //                   : widget.isCourse
                                      //                       ? 2
                                      //                       : 3,
                                      //               paymentMethodIndex[
                                      //                   valuePayment],
                                      //               widget.id);
                                      //         },
                                      //         child: Text(
                                      //           getLang(context).ok,
                                      //           style: const TextStyle(
                                      //               color: Colors.white,
                                      //               fontSize: 20),
                                      //         ),
                                      //       )
                                      //     ]).show();
                                    },
                                    text: getLang(context).register_now),
                              if (widget.isCourse || widget.isTrip)
                                defaultButton(
                                    cubit: cubit,
                                    function: () {
                                      navigateTo(
                                          context,
                                          WebViewPage(
                                            url:
                                                'https://docs.google.com/forms/d/e/1FAIpQLSekmqo1nGfaEFklDTKT_oFtNArgHhfkHA7QGIefspkOBIMkMA/viewform',
                                          ));
                                      return;
                                      // if (TOKEN == null) {
                                      //   showToast(
                                      //       text: getLang(context).please_login,
                                      //       state: ToastStates.SUCCESS);
                                      //   return;
                                      // }
                                      // Alert(
                                      //     context: context,
                                      //     title:
                                      //         getLang(context).choses_Payment,
                                      //     content: Column(
                                      //       children: <Widget>[
                                      //         GroupButton(
                                      //           isRadio: true,
                                      //           onSelected:
                                      //               (index, isSelected) =>
                                      //                   valuePayment = index,
                                      //           buttons: paymentMethod,
                                      //         )
                                      //       ],
                                      //     ),
                                      //     buttons: [
                                      //       DialogButton(
                                      //         color: Colors.transparent,
                                      //         onPressed: () =>
                                      //             Navigator.pop(context),
                                      //         child: Text(
                                      //           getLang(context).cancel,
                                      //           style: const TextStyle(
                                      //               color: Colors.black,
                                      //               fontSize: 20),
                                      //         ),
                                      //       ),
                                      //       DialogButton(
                                      //         color: primaryColor,
                                      //         onPressed: () {
                                      //           Navigator.pop(context);
                                      //           // print(ID);
                                      //           cubit.sendRequest(
                                      //               context,
                                      //               int.parse(ID!),
                                      //               widget.isTrip
                                      //                   ? 1
                                      //                   : widget.isCourse
                                      //                       ? 2
                                      //                       : 3,
                                      //               paymentMethodIndex[
                                      //                   valuePayment],
                                      //               widget.id);
                                      //         },
                                      //         child: Text(
                                      //           getLang(context).ok,
                                      //           style: const TextStyle(
                                      //               color: Colors.white,
                                      //               fontSize: 20),
                                      //         ),
                                      //       )
                                      //     ]).show();
                                    },
                                    text: getLang(context).register_now)
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void paymentDetails(int type) {
    String details = '';
    String actionButton = '';
    if (type == 0) {
      details = getLang(context).payment_chef;
      actionButton = getLang(context).payment_chef_action_button;
    } else if (type == 1) {
      details = getLang(context).payment_vodafone;
      actionButton = getLang(context).payment_vodafone_action_button;
    } else if (type == 2) {
      details = getLang(context).payment_cib;
      actionButton = getLang(context).payment_cib_action_button;
    } else {
      details = getLang(context).payment_easy;
      actionButton = getLang(context).payment_easy_action_button;
    }
    Alert(
        style: AlertStyle(titleStyle: TextStyle(fontWeight: FontWeight.bold)),
        context: context,
        title: getLang(context).payment_details,
        content: Column(
          children: <Widget>[
            Text(
              details,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w400),
            )
          ],
        ),
        buttons: [
          DialogButton(
            color: primaryColor,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              getLang(context).ok,
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          DialogButton(
            color: primaryColor,
            onPressed: () async {
              if (type == 0) {
                if (!await launchUrl(Uri.parse("https://g.page/ChefchaounCo"))) {
                  throw 'Could not launch https://g.page/ChefchaounCo';
                }
              } else if (type == 1) {
                Navigator.pop(context);

                Clipboard.setData(new ClipboardData(text: "01064114225")).then((_) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content:
                          Text(getLang(context).localeName == "ar" ? 'تم النسخ 01064114225' : '01064114225 copied')));
                });
              } else if (type == 2) {
                Navigator.pop(context);

                Clipboard.setData(new ClipboardData(text: "100029925237")).then((_) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content:
                          Text(getLang(context).localeName == "ar" ? '100029925237 تم النسخ' : '100029925237 copied')));
                });
              } else {
                if (!await launchUrl(Uri.parse("https://easykash.net/PWQ8938"))) {
                  throw 'Could not launch https://easykash.net/PWQ8938';
                }
              }
            },
            child: Text(
              actionButton,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ]).show();
  }

// @override
// void dispose() {
//   super.dispose();
//   _controller.dispose();
// }
}
