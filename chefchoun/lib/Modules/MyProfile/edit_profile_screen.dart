import 'package:chefchaoun_app/Modules/Login_Register/Cubit/cubit.dart';
import 'package:chefchaoun_app/Modules/Login_Register/Cubit/states.dart';
import 'package:chefchaoun_app/Modules/Login_Register/register_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfileScreen extends StatelessWidget {
  var nameController = TextEditingController();
  var phoneController = TextEditingController();
  var passwordController = TextEditingController();
  bool pickedImage = false;
  @override
  Widget build(BuildContext context) {
    nameController.text = NAME!;
    phoneController.text = PHONENUMBER!;
    return BlocConsumer<LoginRegisterCubit, LoginRegisterStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = LoginRegisterCubit.get(context);
        return Scaffold(
          floatingActionButton: ChatComponent(),
          appBar: AppBar(
            title: Text(
              getLang(context).edit_profile,
            ),
            centerTitle: true,
            leading: backScreen(context: context),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(10.0),
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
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
                      pickedImage = true;
                    },
                    child: CircleAvatar(
                      radius: 70.0,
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
                    25.0,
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
                    25.0,
                  ),
                ),
                defaultFormField(
                  cubit: AppCubit.get(context),
                  controller: passwordController,
                  type: TextInputType.visiblePassword,
                  validateMsg: getLang(context).password,
                  label: getLang(context).password,
                  prefix: Icons.lock_outlined,
                  suffix: LoginRegisterCubit.get(context).suffix,
                  isPassword: LoginRegisterCubit.get(context).isPassword,
                  suffixPressed: () {
                    LoginRegisterCubit.get(context).changePasswordVisibility();
                  },
                ),
                SizedBox(
                  height: heightResponsive(
                    context,
                    20.0,
                  ),
                ),
                defaultButton(
                  cubit: AppCubit.get(context),
                  function: () {
                    cubit.editMyProfile(
                      image: pickedImage,
                      context: context,
                      name: nameController.text,
                      phone: phoneController.text,
                      password: passwordController.text,
                    );
                  },
                  text: getLang(context).update,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
