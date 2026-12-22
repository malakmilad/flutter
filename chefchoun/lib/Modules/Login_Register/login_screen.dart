import 'package:chefchaoun_app/Modules/Login_Register/Cubit/cubit.dart';
import 'package:chefchaoun_app/Modules/Login_Register/Cubit/states.dart';
import 'package:chefchaoun_app/Modules/Login_Register/forget_password.dart';
import 'package:chefchaoun_app/Modules/Login_Register/register_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Network/Notification/NotificationsManager.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginRegisterCubit, LoginRegisterStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = LoginRegisterCubit.get(context);
        return Scaffold(
          floatingActionButton: ChatComponent(),
          appBar: AppBar(),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: heightResponsive(
                        context,
                        3.0,
                      ),
                      width: double.infinity,
                      child: Image(
                        width: MediaQuery.of(context).size.width / 2,
                        image: AssetImage(
                          "assets/images/login_logo.png",
                        ),
                      ),
                    ),
                    SizedBox(
                      height: heightResponsive(
                        context,
                        30.0,
                      ),
                    ),
                    Text(
                      getLang(context).login,
                      style: Theme.of(context).textTheme.headline1!.copyWith(
                            fontSize: 35.0,
                          ),
                    ),
                    SizedBox(
                      height: heightResponsive(
                        context,
                        35.0,
                      ),
                    ),
                    defaultFormField(
                      cubit: AppCubit.get(context),
                      controller: emailController,
                      type: TextInputType.emailAddress,
                      validateMsg: getLang(context).email_address,
                      label: getLang(context).email_address,
                      prefix: Icons.email,
                    ),
                    SizedBox(
                      height: heightResponsive(
                        context,
                        20.0,
                      ),
                    ),
                    defaultFormField(
                      cubit: AppCubit.get(context),
                      controller: passwordController,
                      isPassword: cubit.isPassword,
                      type: TextInputType.visiblePassword,
                      validateMsg: getLang(context).password_error,
                      label: getLang(context).password,
                      prefix: Icons.lock_outlined,
                      suffix: cubit.suffix,
                      suffixPressed: () {
                        cubit.changePasswordVisibility();
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    GestureDetector(
                      onTap: () {
                        navigateTo(context, ForegetPassword());
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text('${getLang(context).forget_password}',
                              style: Theme.of(context).textTheme.caption!.copyWith(
                                    fontSize: 15.0,
                                    color: AppCubit.get(context).isDark ? secondaryColor : primaryColor,
                                  )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: heightResponsive(
                        context,
                        20.0,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        defaultButton(
                          cubit: AppCubit.get(context),
                          width: widthResponsive(
                            context,
                            3.0,
                          ),
                          function: () {
                            if (formKey.currentState!.validate()) {
                              cubit.login(2, emailController.text, passwordController.text, context);
                            }
                          },
                          text: getLang(context).login,
                          isUpperCase: true,
                        ),
                        SizedBox(
                          height: heightResponsive(
                            context,
                            55.0,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              getLang(context).do_not_have_email,
                              style: Theme.of(context).textTheme.caption!.copyWith(
                                    fontSize: 15.0,
                                  ),
                            ),
                            InkWell(
                              onTap: () {
                                navigateTo(
                                  context,
                                  RegisterScreen(),
                                );
                              },
                              child: Text(
                                getLang(context).signup,
                                style: Theme.of(context).textTheme.caption!.copyWith(
                                      fontSize: 15.0,
                                      color: AppCubit.get(context).isDark ? secondaryColor : primaryColor,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
