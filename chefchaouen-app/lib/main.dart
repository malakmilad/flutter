import 'dart:async';
import 'package:chefchaoun_app/Layouts/splash_screen.dart';
import 'package:chefchaoun_app/Modules/Login_Register/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Local/cache_helper.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/dio_helper.dart';
import 'package:chefchaoun_app/Shared/Style/theme.dart';
import 'package:chefchaoun_app/dynamic_link.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'Shared/Components/constants.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("Handling a background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  DynamicLink().initDynamicLick();
  FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  NotificationSettings notificationSettings =
      await firebaseMessaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    if (message.notification != null) {
      debugPrint(
          'Message also contained a notification: ${message.notification}');
    }
  });
  firebaseMessaging.subscribeToTopic('all');
  await CacheHelper.init();
  DioHelper.init();
  await Hive.initFlutter();
  await Hive.openBox(EMAIL_HIVE);
  await Hive.openBox(IMAGE_HIVE);
  await Hive.openBox(LANG_HIVE);
  await Hive.openBox(ID_HIVE);
  await Hive.openBox(MOBILE_HIVE);
  await Hive.openBox(PHONE_NUMBER_HIVE);
  await Hive.openBox(NAME_HIVE);
  await Hive.openBox(TOKEN_HIVE);
  bool? isDark = CacheHelper.getData(key: 'isDark');
  runApp(MyApp(
    isDark: isDark,
  ));
  Timer(Duration(seconds: 1), () {
    updateToken();
  });
}

// ignore: must_be_immutable
class MyApp extends StatelessWidget {
  bool? isDark;

  MyApp({this.isDark});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) => AppCubit()
            ..getHome()
            ..getWorkShops(),
        ),
        BlocProvider(
          create: (BuildContext context) => LoginRegisterCubit(),
        ),
      ],
      child: BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Chefchaoun',
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: cubit.isDark ? ThemeMode.dark : ThemeMode.light,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en', 'US'),
              Locale('ar', 'AR'),
            ],
            locale: Locale.fromSubtags(languageCode: cubit.language),
            home: SplashScreen(),
            builder: EasyLoading.init(),
          );
        },
      ),
    );
  }
}
