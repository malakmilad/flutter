import 'package:chefchaoun_app/Layouts/splash_screen.dart';
import 'package:chefchaoun_app/Modules/MyProfile/edit_profile_screen.dart';
import 'package:chefchaoun_app/Modules/MyProfile/return_policy_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is DeleteAccountSuccessState) {
          navigateAndFinish(context, SplashScreen());
        }
      },
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Scaffold(
          floatingActionButton: ChatComponent(),
          appBar: AppBar(
            title: Text(getLang(context).profile,
                style: Theme.of(context).textTheme.headline1),
            centerTitle: true,
            leading: backScreen(context: context),
          ),
          body: SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                SizedBox(
                  height: heightResponsive(
                    context,
                    35.0,
                  ),
                ),
                CirclePic(
                  iWidthPic: 120,
                  iHeightPic: 120,
                  iImage: BASE_URL_IMAGES_UPLOADS + USERS_PATH + IMAGE!,
                  iFromNetwork: true,
                ),
                SizedBox(
                  height: heightResponsive(
                    context,
                    35.0,
                  ),
                ),
                Text(
                  NAME!,
                  style: Theme.of(context).textTheme.headline1,
                ),
                SizedBox(
                  height: heightResponsive(
                    context,
                    35.0,
                  ),
                ),
                defaultButton(
                  cubit: cubit,
                  function: () {
                    navigateTo(
                      context,
                      EditProfileScreen(),
                    );
                  },
                  text: getLang(context).edit,
                  radius: 25,
                  width: 150.0,
                ),
                SizedBox(
                  height: heightResponsive(
                    context,
                    35.0,
                  ),
                ),
                Container(
                  color: Colors.grey[300],
                  width: double.infinity,
                  height: heightResponsive(
                    context,
                    25.0,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Text(
                          getLang(context).preferences,
                          style: Theme.of(context).textTheme.subtitle1,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: heightResponsive(
                    context,
                    40.0,
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.5,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.language,
                          ),
                          SizedBox(
                            width: widthResponsive(
                              context,
                              25.0,
                            ),
                          ),
                          Text(
                            getLang(context).language,
                            style: Theme.of(context).textTheme.headline1,
                          ),
                        ],
                      ),
                      LangSwitch(
                        cubit,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: heightResponsive(
                    context,
                    40.0,
                  ),
                ),
                // Container(
                //   width: double.infinity,
                //   padding: const EdgeInsets.symmetric(
                //     horizontal: 10.5,
                //   ),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //     children: [
                //       Row(
                //         children: [
                //           const Icon(
                //             Icons.dark_mode_outlined,
                //           ),
                //           SizedBox(
                //             width: widthResponsive(
                //               context,
                //               25.0,
                //             ),
                //           ),
                //           Text(
                //             getLang(context).theme,
                //             style: Theme.of(context).textTheme.headline1,
                //           ),
                //         ],
                //       ),
                //       ModeSwitch(
                //         cubit,
                //         true,
                //       ),
                //     ],
                //   ),
                // ),
                // SizedBox(
                //   height: heightResponsive(
                //     context,
                //     40.0,
                //   ),
                // ),
                GestureDetector(
                  onTap: () {
                    navigateTo(context, ReturnPolicyScreen());
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.5,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.policy,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              getLang(context).policy_privacy,
                              style: Theme.of(context).textTheme.headline1,
                            ),
                          ],
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  height: heightResponsive(
                    context,
                    30.0,
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    await cubit.clearHive();
                    navigateAndFinish(context, SplashScreen());
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.logout,
                          color: Colors.red,
                        ),
                        SizedBox(
                          width: widthResponsive(
                            context,
                            25.0,
                          ),
                        ),
                        Text(
                          getLang(context).logout,
                          style:
                              Theme.of(context).textTheme.headline1!.copyWith(
                                    color: Colors.red,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: heightResponsive(
                    context,
                    30.0,
                  ),
                ),
                state is DeleteAccountLoadingState
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : GestureDetector(
                        onTap: () {
                          cubit.deleteAccount();
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              SizedBox(
                                width: widthResponsive(
                                  context,
                                  25.0,
                                ),
                              ),
                              Text(
                                getLang(context).delete_account,
                                style: Theme.of(context)
                                    .textTheme
                                    .headline1!
                                    .copyWith(
                                      color: Colors.red,
                                    ),
                              ),
                            ],
                          ),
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
