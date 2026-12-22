import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/screens/main_screen.dart';
import 'package:flutter_api_wordpress/services/auth/cubit/auth_cubit.dart';
import 'package:flutter_api_wordpress/widgets/custom_button_field.dart';
import 'package:flutter_api_wordpress/widgets/custom_text_input_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static String name = 'Register Screen';
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String? username;
  String? email;
  String? password;
  bool apiLoad = false;
  bool apiCall = false;
  bool hidePassword = true;
  GlobalKey<FormState> formKey = GlobalKey();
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
                          icon: const Icon(Icons.arrow_back),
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
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 30,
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
                      onChange: (data) {
                        setState(() {
                          username = data;
                        });
                      },
                      validator: (String? value) {
                        if (value!.isEmpty) {
                          return 'username is required';
                        }
                        return null;
                      },
                      hintText: 'username',
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextInputField(
                      obsureText: false,
                      validator: validateEmail,
                      hintText: 'email',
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
                      obsureText: true,
                      validator: validatePassword,
                      hintText: 'password',
                      onChange: (data) {
                        setState(() {
                          password = data;
                        });
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomButtonField(
                      buttonText: 'Sign Up',
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            apiLoad = true;
                          });
                          cubit.postRegister(
                            username: username,
                            email: email,
                            password: password,
                          );
                          Navigator.pushNamed(context, MainScreen.name);
                        }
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
