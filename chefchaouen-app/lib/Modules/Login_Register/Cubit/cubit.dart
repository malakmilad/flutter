import 'dart:async';
import 'dart:io';
import 'package:chefchaoun_app/Modules/Home/home_screen.dart';
import 'package:chefchaoun_app/Modules/Login_Register/verfy_account/verfy_account.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Components/loaders/loaders.dart';
import 'package:dio/dio.dart';
import 'package:chefchaoun_app/Modules/Login_Register/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/dio_helper.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http_parser/http_parser.dart';

class LoginRegisterCubit extends Cubit<LoginRegisterStates> {
  LoginRegisterCubit() : super(LoginRegisterInitialState());

  static LoginRegisterCubit get(context) => BlocProvider.of(context);

  IconData suffix = Icons.visibility_outlined;
  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    emit(LoginRegisterChangePasswordVisibilityState());
  }

  File? profileImage;
  var picker = ImagePicker();

  Future<void> getCameraProfileImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      profileImage = File(pickedFile.path);
      emit(LoginRegisterProfileImagePickedSuccessState());
    } else {
      print('No image selected !!!');
      emit(LoginRegisterProfileImagePickedErrorState());
    }
  }

  Future<void> getGalleryProfileImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      profileImage = File(pickedFile.path);
      emit(LoginRegisterProfileImagePickedSuccessState());
    } else {
      print('No image selected !!!');
      emit(LoginRegisterProfileImagePickedErrorState());
    }
  }

  Future<void> editMyProfile({
    required BuildContext context,
    String? name,
    String? phone,
    required bool image,
    String? password,
  }) async {
    Loaders.startLoading(context);
    FormData data = FormData.fromMap({
      "token": "$TOKEN",
      "user_id": ID,
      if (image)
        "image": await MultipartFile.fromFile(
          profileImage!.path,
          filename: "@" + profileImage!.path.split('/').last,
          contentType: MediaType("image", "jpeg"), //important
        ),
      if (phone != null) "phonenumber": phone,
      if (name != null) "name": name,
      if (password != null) "password": password,
    });
    DioHelper.postForm(
      url: EDIT_PROFILE,
      data: data,
    ).then((value) async {
      Loaders.endLoading(context);
      print(value.data);
      if (value.data['status']['code'] == 1) {
        try {
          if (name != null) {
            await Hive.box(NAME_HIVE).put(NAME_HIVE, name);
            NAME = name;
          }
          if (image) {
            await Hive.box(IMAGE_HIVE).put(IMAGE_HIVE, value.data['response']['image']);
            IMAGE = value.data['response']['image'];
          }
          showToast(
            text: 'تم تحديث البيانات بنجاح',
            state: ToastStates.SUCCESS,
          );
        } catch (err) {
          showToast(
            text: 'حدث خطأ اثناء حفظ البيانات..!',
            state: ToastStates.ERROR,
          );
        }
      } else if (value.data['status']['code'] == 0) {
        showToast(
          text: value.data['error'],
          state: ToastStates.ERROR,
        );
      }
    }).catchError((onError) {
      print("Edit My Profile ERROR : " + onError.toString());
    });
  }

  Future<void> register(
    String email,
    String name,
    String password,
    String phone,
    BuildContext context,
  ) async {
    Loaders.startLoading(context);
    FormData data = FormData.fromMap({
      if (profileImage != null)
        'image': await MultipartFile.fromFile(
          profileImage!.path,
          filename: "@" + profileImage!.path.split('/').last,
          contentType: MediaType("image", "jpeg"), //important
        ),
      "phonenumber": phone,
      "password": password,
      "email": email,
      "name": name
    });
    await DioHelper.postForm(url: REGISTER, data: data).then((value) async {
      Loaders.endLoading(context);
      if (value.data['status']['code'] == 1) {
        showToast(
          text: 'Register Success',
          state: ToastStates.SUCCESS,
        );
        login(1, email, password, context);
        navigateTo(context, VerifyAccount(email, password));
      } else if (value.data['status']['code'] == 0) {
        showToast(
          text: value.data['error'],
          state: ToastStates.ERROR,
        );
      }
    }).catchError((error) {
      print(error);
      Loaders.endLoading(context);
    });
  }

  void login(
    int type,
    String email,
    String password,
    BuildContext context,
  ) {
    Loaders.startLoading(context);
    emit(LoginRegisterSuccessState());
    Map<String, dynamic> data = {
      "email": email,
      "password": password,
    };
    DioHelper.postData(
      url: LOGIN,
      data: data,
    ).then((value) {
      Loaders.endLoading(context);
      if (value.data['status']['code'] == 1) {
        saveData(value).then((_) {
          // showToast(
          //   text: 'Login Success',
          //   state: ToastStates.SUCCESS,
          // );
          navigateAndFinish(
            context,
            HomeScreen(),
          );
        });
      } else if (value.data['status']['code'] == 0) {
        if (value.data['error'] == 'das') {
          if (type == 2) {
            navigateTo(context, VerifyAccount(email, password));
          }
        }
        showToast(
          text: value.data['error'],
          state: ToastStates.ERROR,
        );
      }
      emit(LoginRegisterSuccessState());
    }).catchError((onError) {
      Loaders.endLoading(context);
      emit(LoginRegisterErrorState());
    });
  }

  Future<void> saveData(value) async {
    try {
      await Hive.box(TOKEN_HIVE).put(TOKEN_HIVE, value.data['response']['token']);
      await Hive.box(NAME_HIVE).put(NAME_HIVE, value.data['response']['name']);
      await Hive.box(MOBILE_HIVE).put(MOBILE_HIVE, value.data['response']['mobile']);
      await Hive.box(PHONE_NUMBER_HIVE).put(PHONE_NUMBER_HIVE, value.data['response']['phonenumber']);
      await Hive.box(EMAIL_HIVE).put(EMAIL_HIVE, value.data['response']['email']);
      await Hive.box(IMAGE_HIVE).put(IMAGE_HIVE, value.data['response']['image']);
      await Hive.box(ID_HIVE).put(ID_HIVE, value.data['response']['id'].toString());
      ID = value.data['response']['id'].toString();
      NAME = value.data['response']['name'];
      EMAIL = value.data['response']['email'];
      TOKEN = value.data['response']['token'];
      MOBILE = value.data['response']['mobile'];
      PHONENUMBER = value.data['response']['phonenumber'];
      IMAGE = value.data['response']['image'];
      updateToken();
    } catch (err) {
      showToast(
        text: 'حدث خطأ اثناء حفظ البيانات..!',
        state: ToastStates.ERROR,
      );
    }
    return;
  }

  var _timer;
  int countTimer = 0;

  void startTimer() {
    const oneSec = const Duration(seconds: 1);
    if (countTimer == 0) {
      countTimer = 60;
      _timer = new Timer.periodic(
        oneSec,
        (Timer timer) {
          if (countTimer == 0) {
            timer.cancel();
          } else {
            countTimer--;
          }
          emit(LoginRegisterTimerState());
        },
      );
    }
  }

  Future<void> resetPassword(context, String email) async {
    Map<String, dynamic> data = {
      "email": email,
    };
    try {
      await DioHelper.postData(
        url: RESET_PASSWORD,
        data: data,
      );
    } catch (err) {}
  }
}
