import 'package:chefchaoun_app/Modules/Login_Register/Cubit/cubit.dart';
import 'package:chefchaoun_app/Modules/Login_Register/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Shared/Network/Notification/NotificationsManager.dart';

RegExp _numeric = RegExp(r'^-?[0-9]+$');

class VerifyAccount extends StatefulWidget {
  String email;
  String password;

  VerifyAccount(this.email, this.password);

  @override
  State<VerifyAccount> createState() => _VerifyAccountState();
}

class _VerifyAccountState extends State<VerifyAccount> {
  final FocusNode _focusNode = FocusNode();
  final FocusNode _focusNode2 = FocusNode();
  final FocusNode _focusNode3 = FocusNode();

  late FocusNode textField1 = FocusNode();

  late FocusNode textField2 = FocusNode();

  late FocusNode textField3 = FocusNode();

  late FocusNode textField4 = FocusNode();

  bool isNumeric(String str) {
    return _numeric.hasMatch(str);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _focusNode2.dispose();
    _focusNode3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    LoginRegisterCubit.get(context).startTimer();
    return BlocConsumer<AppCubit, AppStates>(
        listener: (BuildContext context, state) {},
        builder: (BuildContext context, Object? state) {
          return BlocConsumer<LoginRegisterCubit, LoginRegisterStates>(
              listener: (BuildContext context, state) {},
              builder: (BuildContext context, Object? state) {
                LoginRegisterCubit cubit = LoginRegisterCubit.get(context);
                AppCubit cubit2 = AppCubit.get(context);
                return Scaffold(
                  floatingActionButton: ChatComponent(),
                  backgroundColor: Colors.white,
                  extendBodyBehindAppBar: true,
                  bottomNavigationBar: Stack(
                    children: [
                      Container(
                        height: 150.0,
                        color: Colors.transparent,
                      ),
                      Positioned(
                        left: 0.0,
                        right: 0.0,
                        top: 0.0,
                        bottom: 50,
                        child: SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [],
                          ),
                        ),
                      ),
                    ],
                  ),
                  body: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height / 5,
                        left: 20,
                        right: 20,
                      ),
                      child: Column(
                        children: [
                          const SizedBox(
                            width: 150,
                            child: Image(
                              image: AssetImage('assets/images/Email_Verified_icon.png'),
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                getLang(context).verify,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyText2!
                                    .copyWith(fontSize: 25, fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(
                                  getLang(context).des_verify,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.caption!.copyWith(fontSize: 18),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          SizedBox(
                            width: 150,
                            child: defaultButton(
                                function: () {
                                  cubit.login(1, widget.email, widget.password, context);
                                  // NotificationsManager.setupNotifications(context);
                                },
                                text: getLang(context).confirm,
                                cubit: cubit2),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (cubit.countTimer == 0) {
                                    cubit.startTimer();
                                    cubit.login(1, widget.email, widget.password, context);
                                    showToast(text: getLang(context).code_send, state: ToastStates.SUCCESS);
                                  }
                                },
                                child: Text(
                                  cubit.countTimer == 0
                                      ? getLang(context).resend_code_now
                                      : '${getLang(context).resend_code} ${cubit.countTimer == 60 ? '1:00' : cubit.countTimer}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyText2!
                                      .copyWith(color: cubit.countTimer != 0 ? Colors.grey : secondaryColor),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              });
        });
  }
}
