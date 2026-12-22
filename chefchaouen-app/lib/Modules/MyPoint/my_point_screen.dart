import 'package:chefchaoun_app/Modules/MyPoint/rewards_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:chefchaoun_app/models/Point/point_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyPointScreen extends StatefulWidget {
  final PointModel? pointModel;
  MyPointScreen({
    Key? key,
    this.pointModel,
  }) : super(key: key);
  @override
  State<MyPointScreen> createState() => _MyPointScreenState();
}

class _MyPointScreenState extends State<MyPointScreen> {
  @override
  void initState() {
    super.initState();
    AppCubit.get(context).getPoint(context);
    setState(() {});
  }

  String capitalizeFirstLetter(String text) {
    if (text.isEmpty) {
      return text;
    }
    return text[0].toUpperCase() + text.substring(1);
  }

  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return cubit.pointModels != null
            ? Scaffold(
                floatingActionButton: ChatComponent(),
                appBar: AppBar(
                  title: Text(
                    getLang(context).point,
                    style: Theme.of(context).textTheme.headline1,
                  ),
                  centerTitle: true,
                  leading: backScreen(context: context),
                ),
                body: Container(
                  color: const Color.fromARGB(250, 250, 250, 250),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Container(
                          child: Column(
                            children: [
                              Container(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Image.asset(
                                          'assets/images/point.png',
                                          width: 50,
                                          height: 50,
                                        ),
                                        Text(
                                          getLang(context).point,
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: primaryColor,
                                          ),
                                        ),
                                        Text(
                                          "${cubit.pointModels!.clientAmount}",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white,
                                ),
                                height: 80,
                              ),
                              SizedBox(
                                height: 16,
                              ),
                              GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    clipBehavior: Clip.antiAlias,
                                    builder: (BuildContext context) {
                                      // Content of the modal (RewardsScreen)
                                      return Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(25),
                                            topRight: Radius.circular(25),
                                          ),
                                        ), // Set your desired height here
                                        child: RewardsScreen(),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          IconButton(
                                            onPressed: () {
                                              showModalBottomSheet(
                                                clipBehavior: Clip.antiAlias,
                                                context: context,
                                                builder:
                                                    (BuildContext context) {
                                                  // Content of the modal (RewardsScreen)
                                                  return Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(25),
                                                        topRight:
                                                            Radius.circular(25),
                                                      ),
                                                    ), // Set your desired height here
                                                    child: RewardsScreen(),
                                                  );
                                                },
                                              );
                                            },
                                            icon: const Icon(
                                              Icons.arrow_back,
                                            ),
                                          ),
                                          Text(
                                            getLang(context).rewards,
                                            style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: primaryColor,
                                            ),
                                          ),
                                          Image.asset(
                                            'assets/images/GIFT-removebg-preview.png',
                                            height: 40,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.white,
                                  ),
                                  height: 150,
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Container(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Image.asset(
                                          'assets/images/images.png',
                                          height: 200,
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                // decoration: BoxDecoration(
                                //   borderRadius: BorderRadius.circular(20),
                                //   color: Colors.white,
                                // ),
                                width: 350,
                                height: 300,
                              ),
                              ElevatedButton(
                                onPressed: () async {},
                                child: Text('Generate Dynamic Link'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : Center(
                child: CircularProgressIndicator(),
              );
      },
    );
  }
}
