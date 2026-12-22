import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/screens/auth/forget_screen.dart';
import 'package:flutter_api_wordpress/screens/auth/register_screen.dart';
import 'package:flutter_api_wordpress/services/auth/cubit/auth_cubit.dart';
import 'package:flutter_api_wordpress/widgets/custom_button_field.dart';
import 'package:flutter_api_wordpress/widgets/custom_text_input_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:password_strength_checker/password_strength_checker.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static String name = 'Login Screen';
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? email;
  String? password;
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
                          'Login',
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
                      validator: (String? value) {
                        if (value!.isEmpty) {
                          return 'password is required';
                        }
                        return null;
                      },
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Text(
                          'forget your password? ',
                          style: TextStyle(
                            color: headColor,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              ForgetPasswordScreen.name,
                            );
                          },
                          icon: const Icon(
                            Icons.arrow_circle_right,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    CustomButtonField(
                      buttonText: 'Login',
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            apiLoad = true;
                          });
                          cubit.postLogin(
                            context: context,
                            email: email,
                            password: password,
                          );
                        }
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Text(
                          "you don't have an account? ",
                          style: TextStyle(
                            color: headColor,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              RegisterScreen.name,
                            );
                          },
                          icon: const Icon(
                            Icons.arrow_circle_right,
                            color: Colors.red,
                          ),
                        ),
                      ],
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
