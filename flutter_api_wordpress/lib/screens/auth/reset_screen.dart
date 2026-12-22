import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/services/auth/cubit/auth_cubit.dart';
import 'package:flutter_api_wordpress/widgets/custom_button_field.dart';
import 'package:flutter_api_wordpress/widgets/custom_text_input_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:password_strength_checker/password_strength_checker.dart';

class ResetScreen extends StatefulWidget {
  const ResetScreen({super.key});
  static String name = 'Reset Screen';
  @override
  State<ResetScreen> createState() => _ResetScreenState();
}

class _ResetScreenState extends State<ResetScreen> {
  String? email;
  String? code;
  String? new_password;
  bool apiLoad = false;
  bool apiCall = false;
  bool hidePassword = true;
  GlobalKey<FormState> formKey = GlobalKey();
  final passNotifier = ValueNotifier<PasswordStrength?>(null);
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AuthCubit.get(context);
          return Scaffold(
            backgroundColor: primaryColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Form(
                key: formKey,
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context, false),
                          icon: const Icon(
                            Icons.arrow_back,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Reset Password',
                          style: TextStyle(
                            fontSize: 20,
                            color: headColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    CustomTextInputField(
                      obsureText: false,
                      validator: validateEmail,
                      hintText: 'Email',
                      onChange: (data) {
                        setState(() {
                          email = data;
                        });
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextInputField(
                      obsureText: false,
                      validator: (String? value) {
                        if (value!.isEmpty) {
                          return 'Code is required';
                        }
                        return null;
                      },
                      hintText: 'code',
                      onChange: (data) {
                        setState(() {
                          code = data;
                        });
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextInputField(
                      obsureText: true,
                      validator: validatePassword,
                      hintText: 'New Password',
                      onChange: (data) {
                        setState(() {
                          new_password = data;
                        });
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomButtonField(
                      buttonText: 'Update',
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            apiLoad = true;
                          });
                          cubit.resetPassword(
                            context: context,
                            email: email,
                            code: code,
                            new_password: new_password,
                          );
                        } else {}
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
