import 'package:chefchaoun_app/Modules/Login_Register/Cubit/cubit.dart';
import 'package:chefchaoun_app/Modules/Login_Register/Cubit/states.dart';
import 'package:chefchaoun_app/Modules/Login_Register/login_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatelessWidget {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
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
          appBar: AppBar(
            leading: backScreen(context: context),
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      getLang(context).signup,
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
                    Center(
                      child: InkWell(
                        onTap: () {
                          showAlertDialog(context, cubit);
                        },
                        child: CircleAvatar(
                          radius: 80.0,
                          backgroundImage: cubit.profileImage != null
                              ? FileImage(cubit.profileImage!)
                              : const AssetImage(
                                  "assets/icons/add_photo.png",
                                ) as ImageProvider,
                        ),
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
                      controller: nameController,
                      type: TextInputType.name,
                      validateMsg: getLang(context).name_error,
                      label: getLang(context).name,
                      prefix: Icons.person,
                    ),
                    SizedBox(
                      height: heightResponsive(
                        context,
                        20.0,
                      ),
                    ),
                    defaultFormField(
                      cubit: AppCubit.get(context),
                      controller: emailController,
                      type: TextInputType.emailAddress,
                      validateMsg: getLang(context).email_address_error,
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
                      controller: phoneController,
                      type: TextInputType.phone,
                      validateMsg: getLang(context).phone_number_error,
                      label: getLang(context).phone_number,
                      prefix: Icons.phone,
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
                      height: heightResponsive(
                        context,
                        15.0,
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
                              cubit.register(
                                emailController.text,
                                nameController.text,
                                passwordController.text,
                                phoneController.text,
                                context,
                              );
                            }
                          },
                          text: getLang(context).signup,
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
                              getLang(context).have_email,
                              style:
                                  Theme.of(context).textTheme.caption!.copyWith(
                                        fontSize: 15.0,
                                      ),
                            ),
                            InkWell(
                              onTap: () {
                                navigateAndFinish(
                                  context,
                                  LoginScreen(),
                                );
                              },
                              child: Text(
                                getLang(context).login,
                                style: Theme.of(context)
                                    .textTheme
                                    .caption!
                                    .copyWith(
                                      fontSize: 15.0,
                                      color: AppCubit.get(context).isDark
                                          ? secondaryColor
                                          : primaryColor,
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

showAlertDialog(BuildContext context, LoginRegisterCubit cubit) {
  Widget galleryButton = TextButton(
    child: const Text("Take a photo from gallery"),
    onPressed: () {
      cubit.getGalleryProfileImage().then((value) {
        Navigator.pop(context);
      });
    },
  );
  Widget cancelButton = TextButton(
    child: const Text("Cancel"),
    onPressed: () {
      Navigator.pop(context);
    },
  );
  AlertDialog alert = AlertDialog(
    actions: [
      galleryButton,
      cancelButton,
    ],
  );
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
