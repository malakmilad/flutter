// import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/user/user_model.dart';
import 'package:flutter_api_wordpress/screens/auth/login_screen.dart';
import 'package:flutter_api_wordpress/screens/auth/reset_screen.dart';
import 'package:flutter_api_wordpress/screens/main_screen.dart';
import 'package:flutter_api_wordpress/widgets/success_dialog.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localstorage/localstorage.dart';
// import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  static AuthCubit get(BuildContext context) {
    return BlocProvider.of(context);
  }

  final dio = Dio();
  UserModel? userModel;
  final LocalStorage storage = LocalStorage('token');
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  void setToken(String? newToken) {
    storage.setItem("token", newToken);
  }

  String getToken() {
    return storage.getItem("token");
  }

  void postLogin({
    required BuildContext context,
    required String? email,
    required String? password,
  }) async {
    try {
      if (email == null || password == null) {
        emit(AuthErrorState());
        return;
      }

      final data = {
        'email': email,
        'password': password,
      };

      final response = await dio.post(
        apiUrl + login,
        data: data,
      );
      if (response.statusCode == 200) {
        final responseData = response.data;
        final newToken = response.data['data']['jwt'];
        setToken(newToken);
        userModel = UserModel.fromJson(responseData);
        emit(AuthSuccessState());
        void showSuccessDialog(BuildContext context) async {
          // Store the context in a variable
          BuildContext dialogContext = context;

          // Show the dialog
          await showDialog(
            context: dialogContext,
            builder: (BuildContext context) {
              return SuccessDialog(
                onOkPressed: () {
                  Navigator.pushNamed(dialogContext, MainScreen.name);
                },
                title: 'Login Successful',
                content: 'You have successfully logged in.',
              );
            },
          );
        }
      } else {
        emit(AuthErrorState());
      }
    } on DioException catch (error) {
      final String errorMessage = error.response?.data['data']['message'];
      if (errorMessage == errorMessage) {
        showSnackBar(context, 'Wrong email or Password');
      }
    } catch (e) {
      showSnackBar(context, 'oops there was error');
    }
  }

  void postRegister({
    required String? username,
    required String? email,
    required String? password,
  }) async {
    try {
      final data = {
        'user_login': username,
        'email': email,
        'password': password,
      };
      final response = await dio.post(
        apiUrl + register,
        data: data,
      );
      if (response.statusCode == 200) {
        final responseData = response.data;
        userModel = UserModel.fromJson(responseData);
        final String token = getToken();
        emit(AuthSuccessState());
      } else {
        emit(AuthErrorState());
      }
    } catch (error) {
      print('Network error: $error');
    }
  }

  void forgetPassword({
    required BuildContext context,
    required String? email,
  }) async {
    try {
      final data = {
        'email': email,
      };
      final response = await dio.post(
        apiUrl + forget,
        data: data,
      );
      if (response.statusCode == 200) {
        final responseData = response.data;
        userModel = UserModel.fromJson(responseData);
        emit(AuthSuccessState());
        Navigator.pushNamed(context, ResetScreen.name);
      } else {
        emit(AuthErrorState());
      }
    } on DioException catch (error) {
      final String errorMessage = error.response?.data['data']['message'];
      if (errorMessage == errorMessage) {
        showSnackBar(context, 'email not found');
      }
    } catch (e) {
      showSnackBar(context, 'oops there was error');
    }
  }

  void resetPassword({
    required BuildContext context,
    required String? email,
    required String? code,
    required String? new_password,
  }) async {
    try {
      final data = {
        'email': email,
        'code': code,
        'new_password': new_password,
      };
      final response = await dio.put(
        apiUrl + reset,
        data: data,
      );
      if (response.statusCode == 200) {
        final responseData = response.data;
        userModel = UserModel.fromJson(responseData);
        emit(AuthSuccessState());
        Navigator.pushNamed(context, LoginScreen.name);
      } else {
        emit(AuthErrorState());
      }
    } on DioException catch (error) {
      final String errorMessage = error.response?.data['data']['message'];
      if (errorMessage == errorMessage) {
        showSnackBar(context, 'email not found or code invalid');
      }
    } catch (e) {
      showSnackBar(context, 'oops there was error');
    }
  }

  void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }
}
