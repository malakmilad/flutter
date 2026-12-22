import 'package:chefchaoun_app/Modules/Login_Register/Cubit/cubit.dart';
import 'package:chefchaoun_app/Modules/Login_Register/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

// ignore: must_be_immutable
class ForegetPassword extends StatefulWidget {
  ForegetPassword({Key? key}) : super(key: key);

  @override
  State<ForegetPassword> createState() => _ForegetPasswordState();
}

class _ForegetPasswordState extends State<ForegetPassword> {
  var emailController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  void resetPassword() {
    LoginRegisterCubit.get(context)
        .resetPassword(context, emailController.text);
    Alert(
        context: context,
        content: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image(
                    width: MediaQuery.of(context).size.width / 3,
                    image: AssetImage(
                      "assets/images/done.png",
                    ),
                  ),
                  SizedBox(
                    height: heightResponsive(
                      context,
                      100.0,
                    ),
                  ),
                  SizedBox(
                    width: 150,
                    child: Text(
                      getLang(context).please_check_your_email,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.caption!.copyWith(
                            fontSize: 20.0,
                          ),
                    ),
                  ),
                ],
              ),
            ),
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
          )
        ]).show();
  }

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
                    Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image(
                            width: MediaQuery.of(context).size.width / 3,
                            image: AssetImage(
                              "assets/images/forget_password.png",
                            ),
                          ),
                          SizedBox(
                            height: heightResponsive(
                              context,
                              100.0,
                            ),
                          ),
                          SizedBox(
                            width: 150,
                            child: Text(
                              getLang(context).forget_password_title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headline1!
                                  .copyWith(
                                    fontSize: 20.0,
                                  ),
                            ),
                          ),
                          SizedBox(
                            height: heightResponsive(
                              context,
                              100.0,
                            ),
                          ),
                          SizedBox(
                            width: 220,
                            child: Text(
                              getLang(context).forget_password_description,
                              textAlign: TextAlign.center,
                              style:
                                  Theme.of(context).textTheme.caption!.copyWith(
                                        fontSize: 15.0,
                                      ),
                            ),
                          ),
                        ],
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
                    Container(
                      width: double.infinity,
                      child: Column(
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
                                resetPassword();
                              }
                            },
                            text: getLang(context).send,
                            isUpperCase: true,
                          ),
                        ],
                      ),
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
