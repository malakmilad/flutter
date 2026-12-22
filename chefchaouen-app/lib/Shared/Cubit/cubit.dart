import 'package:chefchaoun_app/Layouts/splash_screen.dart';
import 'package:chefchaoun_app/Models/Home/home_model.dart';
import 'package:chefchaoun_app/Models/WorkShop/workshop_model.dart';
import 'package:chefchaoun_app/Modules/Attend/attend_main_screen.dart';
import 'package:chefchaoun_app/Modules/Main/main_screen.dart';
import 'package:chefchaoun_app/Modules/Trips/trips_main_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Components/loaders/loaders.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Network/Local/cache_helper.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/dio_helper.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:chefchaoun_app/models/About/about_model.dart';
import 'package:chefchaoun_app/models/Chat/chat_model.dart';
import 'package:chefchaoun_app/models/GroupUsers/group_users_model.dart';
import 'package:chefchaoun_app/models/MessageModel/message_model.dart';
import 'package:chefchaoun_app/models/Point/point_model.dart';
import 'package:chefchaoun_app/models/notifications/notifications.dart';
import 'package:chefchaoun_app/models/rooms/rooms.dart';
import 'package:chefchaoun_app/models/tickets/tickets.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialState());

  static AppCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  List<Widget> bottomScreens = [
    MainScreen(),
    TripsMainScreen(),
    AttendMainScreen(),
  ];

  void deleteAccount() async {
    emit(DeleteAccountLoadingState());
    await DioHelper.postData(url: DELETE, data: {"user_id": ID})
        .then((value) async {
      if (value.statusCode == 200) {
        await clearHive();
        emit(DeleteAccountSuccessState());
      } else {
        emit(DeleteAccountErrorState());
        debugPrint(value.data.toString());
      }
    }).catchError((error) {
      emit(DeleteAccountErrorState());
      debugPrint(error.toString());
    });
  }

  void changeBottom(int index, BuildContext context) {
    currentIndex = index;
    emit(AppBottomNavState());
  }

  List<String> languages = ['ar', 'en'];
  String language = CacheHelper.getData(key: 'language') ?? 'en';

  Future<void> changeLanguage(String lan) async {
    language = lan;
    await CacheHelper.saveData(key: 'language', value: lan);
    emit(AppChangeLanguageState());
  }

  bool isDark = false;
  List<String> modes = ['dark', 'light'];
  String mode = CacheHelper.getData(key: 'isDark') != null &&
          CacheHelper.getData(key: 'isDark') == true
      ? 'dark'
      : 'light';

  void switchMode(String val) {
    mode = val;
    if (val == 'dark' && isDark != true) {
      changeAppMode();
    } else if (val == 'light' && isDark == true) {
      changeAppMode();
    }
  }

  void changeAppMode({bool? fromShared}) {
    if (fromShared != null) {
      isDark = fromShared;
    } else {
      isDark = !isDark;
    }
    CacheHelper.saveData(key: 'isDark', value: isDark).then((value) {
      emit(AppChangeModeState());
    });
  }

  List<String> sliderHome = [
    'https://image.freepik.com/free-photo/female-muslim-speaker-giving-presentation-hall-workshop-audience-conference-hall-asking-participants-audience-conference-event-training-education-diversity-inclusive-concept_155003-38847.jpg',
    'https://image.freepik.com/free-photo/female-muslim-speaker-giving-presentation-hall-university-workshop_155003-3558.jpg',
    'https://image.freepik.com/free-photo/close-up-busy-businesswoman-writing_1098-3428.jpg'
  ];

  List<String> videos = [
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    'https://assets.mixkit.co/videos/preview/mixkit-group-of-friends-partying-happily-4640-large.mp4',
    'https://assets.mixkit.co/videos/preview/mixkit-a-girl-blowing-a-bubble-gum-at-an-amusement-park-1226-large.mp4',
  ];
  List<String> videosImage = [
    'https://image.freepik.com/free-photo/landscape-contry-road-travel-destination-rural-concept_53876-14122.jpg',
    'https://image.freepik.com/free-psd/retro-halftone-smart-effect-collection_107441-1.jpg',
    'https://image.freepik.com/free-photo/taking-photos-lake_1088-88.jpg',
    'https://image.freepik.com/free-vector/abstract-blue-grunge-watercolor-patterned-background-vector_53876-108925.jpg',
  ];

  Future<void> clearHive() async {
    await Hive.box(TOKEN_HIVE).clear();
    await Hive.box(NAME_HIVE).clear();
    await Hive.box(MOBILE_HIVE).clear();
    await Hive.box(EMAIL_HIVE).clear();
    await Hive.box(IMAGE_HIVE).clear();
    await Hive.box(ID_HIVE).clear();
    TOKEN = null;
    return;
  }

  HomeModel? homeModel;
  bool loadingHome = true;

  void getHome() {
    loadingRoom = true;
    emit(GetHomeDataLoadingState());
    DioHelper.getData(
      url: HOME,
    ).then((value) {
      if (value.data['status']['code'] == 1) {
        homeModel = HomeModel.fromJson(value.data);
        homeModel!.trips!.trips
            .sort(((a, b) => a.created_at!.compareTo(b.created_at!)));
        homeModel!.workSpace!.workspaces
            .sort(((a, b) => a.created_at!.compareTo(b.created_at!)));
      } else if (value.data['status']['code'] == 0) {
        showToast(
            text: 'يوجد خطأ اثناء تحميل البيانات..!', state: ToastStates.ERROR);
      }

      loadingHome = false;
      emit(GetHomeDataSuccessState());
    }).catchError((onError) {
      debugPrint("Get Home Data Error : " + onError.toString());
      loadingHome = false;
      emit(GetHomeDataErrorState());
    });
  }

  WorkShopModels? workShopModels;

  void getWorkShops() {
    emit(GetWorkShopsDataLoadingState());
    DioHelper.getData(
      url: WORKSHOP,
    ).then((value) {
      workShopModels = WorkShopModels.fromArray(value.data);
      emit(GetWorkShopsDataSuccessState());
    }).catchError((onError) {
      debugPrint("Get WorkShops Data Error : " + onError.toString());
      emit(GetWorkShopsDataErrorState());
    });
  }

  List<AboutModel> aboutModel = [];
  AboutModels? aboutModels;

  void getAbout() {
    emit(GetAboutDataLoadingState());
    DioHelper.getData(
      url: ABOUT,
    ).then((value) {
      aboutModels = AboutModels.fromArray(value.data);
      aboutModel = aboutModels!.about;
      emit(GetAboutDataSuccessState());
    }).catchError((onError) {
      debugPrint("Get About Data Error : " + onError.toString());
      emit(GetAboutDataErrorState());
    });
  }

  RoomsModels? roomsModels;
  RoomsModels? roomsMeetingModels;
  bool loadingRoom = false;
  List<String> roomsName = [];
  List<String> roomsName_ar = [];

  void getRooms(int type) {
    roomsName = [];
    loadingRoom = true;
    emit(GetRoomDataLoadingState());
    DioHelper.getData(
      url: type == 1 ? ROOM : ROOM_MEETING,
    ).then((value) {
      loadingRoom = false;
      if (type == 1) {
        roomsModels = RoomsModels.fromArray(value.data);
        roomsModels!.rooms.forEach((room) {
          roomsName.add(room.title!);
          roomsName_ar.add(room.title_ar!);
        });
      } else {
        roomsMeetingModels = RoomsModels.fromArray(value.data);
        roomsMeetingModels!.rooms.forEach((room) {
          roomsName.add(room.title!);
          roomsName_ar.add(room.title_ar!);
        });
      }
      emit(GetRoomDataSuccessState());
    }).catchError((onError) {
      loadingRoom = false;
      debugPrint("Get About Data Error : " + onError.toString());
      emit(GetRoomDataErrorState());
    });
  }

  void sendRequest(
      context, int userId, int type, int typePayment, int targetId) {
    Loaders.startLoading(context);
    emit(SendRequestLoadingState());
    Map<String, dynamic> data = {
      'token': TOKEN,
      'user_id': userId,
      'type': type,
      'method': typePayment,
      'target_id': targetId,
    };
    DioHelper.postData(
      url: SEND_REQUEST,
      data: data,
    ).then((value) {
      Loaders.endLoading(context);
      if (value.data['status']['code'] == 1) {
        showToast(
            text: getLang(context).request_send, state: ToastStates.SUCCESS);
      } else if (value.data['status']['code'] == -1) {
        logOut(context);
      } else {
        print(value.data);
        showToast(text: 'error', state: ToastStates.SUCCESS);
      }
      emit(SendRequestSuccessState());
    }).catchError((onError) {
      Loaders.endLoading(context);
      print(onError);
      showToast(text: 'error', state: ToastStates.SUCCESS);
      emit(SendRequestErrorState());
    });
  }

  void checkIn(context, int type, String code, String roomName) {
    Loaders.startLoading(context);
    emit(SendRequestLoadingState());
    Map<String, dynamic> data = {
      'token': TOKEN,
      'user_id': int.parse(ID!),
      'room': type,
      'name': roomName,
      'code': code,
      'time': (DateTime.now()).toString().split('.')[0]
    };
    DioHelper.postData(
      url: CHECK_IN,
      data: data,
    ).then((value) {
      Loaders.endLoading(context);
      print(value.data);
      if (value.data['status']['code'] == 1) {
        showToast(text: value.data['response'], state: ToastStates.SUCCESS);
        checkStatus(type, context);
      } else if (value.data['status']['code'] == -1) {
        logOut(context);
      } else {
        showToast(text: value.data['error'], state: ToastStates.ERROR);
      }
      emit(SendRequestSuccessState());
    }).catchError((onError) {
      print(onError);
      Loaders.endLoading(context);
      showToast(text: 'error', state: ToastStates.SUCCESS);
      print(onError);
      emit(SendRequestErrorState());
    });
  }

  void checkOut(context, int type, String code) {
    Loaders.startLoading(context);
    emit(SendRequestLoadingState());
    Map<String, dynamic> data = {
      'token': TOKEN,
      'user_id': int.parse(ID!),
      'room': type,
      'code': code,
      'time': (DateTime.now()).toString().split('.')[0]
    };
    DioHelper.postData(
      url: CHECK_OUT,
      data: data,
    ).then((value) {
      Loaders.endLoading(context);
      if (value.data['status']['code'] == 1) {
        showToast(
            text: value.data['response'].toString(),
            state: ToastStates.SUCCESS);
        checkStatus(type, context);
      } else if (value.data['status']['code'] == -1) {
        logOut(context);
      } else {
        showToast(
            text: value.data['error'].toString(), state: ToastStates.SUCCESS);
      }
      emit(SendRequestSuccessState());
    }).catchError((onError) {
      Loaders.endLoading(context);
      print(onError);
      showToast(text: 'error', state: ToastStates.SUCCESS);
      emit(SendRequestErrorState());
    });
  }

  bool indivRoom = false;
  bool meetingRoom = false;

  Future<void> checkStatus(int type, context) async {
    if (type == 1)
      indivRoom = false;
    else
      meetingRoom = false;
    emit(checkLoadingState());
    Map<String, dynamic> data = {
      "token": TOKEN,
      "user_id": int.parse(ID!),
      "room": type
    };
    await DioHelper.postData(
      url: CHECK_STATUS,
      data: data,
    ).then((value) {
      if (value.data['status']['code'] == 1) {
        if (type == 1)
          indivRoom = true;
        else
          meetingRoom = true;
      } else {
        if (type == 1)
          indivRoom = false;
        else
          meetingRoom = false;
      }
      emit(checkSuccessState());
    }).catchError((onError) {
      if (type == 1)
        indivRoom = false;
      else
        meetingRoom = false;
      Loaders.endLoading(context);
      showToast(text: 'error', state: ToastStates.SUCCESS);
      emit(checkErrorState());
    });
  }

  void notificationsSetRead() {
    print(131);
    Map<String, dynamic> data = {"token": TOKEN, "user_id": int.parse(ID!)};
    DioHelper.postData(
      url: NOTIFICATIONS_IF_UNREAD,
      data: data,
    ).then((value) {
      print(value.data);
    }).catchError((onError) {});
  }

  NotifyModels? notifyModels;
  bool loadingNotify = false;

  void getNotifications() {
    loadingNotify = true;
    emit(checkLoadingState());
    Map<String, dynamic> data = {"token": TOKEN, "user_id": int.parse(ID!)};
    DioHelper.postData(
      url: NOTIFICATIONS,
      data: data,
    ).then((value) {
      print(value.data);
      notifyModels = NotifyModels.fromArray(value.data);
      loadingNotify = false;
      print(notifyModels!.notify.length);
      emit(checkSuccessState());
    }).catchError((onError) {
      loadingNotify = false;
      print(onError);
      emit(checkErrorState());
    });
  }

  TicketModels? ticketModels;
  bool loadingTicket = true;
  bool ifThereTicket = false;

  void getTickets(context) {
    loadingTicket = true;
    emit(checkLoadingState());
    Map<String, dynamic> data = {
      "token": TOKEN,
      "user_id": int.parse(ID!),
    };
    DioHelper.postData(
      url: TICKETS,
      data: data,
    ).then((value) {
      ticketModels = TicketModels.fromArray(value.data);
      if (value.data.length > 0) {
        ifThereTicket = true;
      }
      loadingTicket = false;
      emit(checkSuccessState());
    }).catchError((onError) {
      print(onError);
      loadingTicket = false;
      emit(checkErrorState());
    });
  }

  PointModel? pointModels;
  bool loadingPoint = true;
  void getPoint(context) {
    loadingPoint = true;
    emit(checkLoadingState());
    Map<String, dynamic> data = {
      "token": TOKEN,
      "user_id": int.parse(ID!),
    };
    DioHelper.postData(url: POINTS, data: data).then((value) {
      pointModels = PointModel.fromJson(value.data);
      loadingPoint = false;
      emit(checkSuccessState());
    }).catchError((onError) {
      print(onError);
      loadingPoint = false;
      emit(checkErrorState());
    });
  }

  int getTripId(int id) {
    int index = 0;
    for (int i = 0; i < homeModel!.trips!.trips.length; i++) {
      if (homeModel!.trips!.trips[i].id == id) {
        index = i;
      }
    }
    return index;
  }

  List<ChatModel> tripsChats = [];
  bool getTripsChatsLoading = true;

  void getTripsChats() {
    getTripsChatsLoading = true;
    emit(GetTripChatLoadingState());
    FirebaseDatabase.instance.ref('chats/trips').onValue.listen((event) {
      tripsChats = [];
      event.snapshot.children.forEach((element) {
        Map<dynamic, dynamic> tripe = element.value as Map<dynamic, dynamic>;
        element.child('users').children.forEach((element) {
          Map<dynamic, dynamic> el = element.value as Map<dynamic, dynamic>;
          if (el['id'] == int.parse(ID!)) {
            tripsChats.add(ChatModel.forJson(tripe));
          }
        });
      });
      getTripsChatsLoading = false;
      emit(GetTripChatSuccessState());
    });
  }

  List<ChatModel> coursesChats = [];
  bool getCoursesChatsLoading = true;

  void getCoursesChats() {
    getCoursesChatsLoading = true;
    emit(GetCourseChatLoadingState());
    FirebaseDatabase.instance.ref('chats/courses').onValue.listen((event) {
      coursesChats = [];
      event.snapshot.children.forEach((element) {
        Map<dynamic, dynamic> course = element.value as Map<dynamic, dynamic>;
        element.child('users').children.forEach((element) {
          Map<dynamic, dynamic> el = element.value as Map<dynamic, dynamic>;
          if (el['id'] == int.parse(ID!)) {
            coursesChats.add(ChatModel.forJson(course));
          }
        });
      });
      getCoursesChatsLoading = false;
      emit(GetCourseChatSuccessState());
    });
  }

  List<MessageModel> messages = [];
  bool getMessagesLoading = true;

  void getMessages({
    required String chatType,
    required String id,
  }) {
    getMessagesLoading = true;
    emit(GetMessagesLoadingState());
    FirebaseDatabase.instance
        .ref('chats/$chatType/$id/messages')
        .orderByChild('msgTime')
        .onValue
        .listen((event) {
      messages = [];
      event.snapshot.children.forEach((element) {
        messages
            .add(MessageModel.fromJson(element.value as Map<dynamic, dynamic>));
      });
      getMessagesLoading = false;
      emit(GetMessagesSuccessState());
    });
  }

  void sendMessage({
    required String chatType,
    required String chatId,
    required String text,
    required String date,
    required int senderId,
    required String name,
    required String image,
  }) {
    MessageModel model = MessageModel(
      msgText: text,
      msgDate: date,
      senderId: senderId,
      senderName: name,
      userImage: image,
    );
    FirebaseDatabase.instance
        .ref('chats/$chatType/$chatId/messages')
        .push()
        .set(model.toMap())
        .then((value) {
      print('Sent Message Success!!');
      emit(SendMessagesSuccessState());
    }).catchError((onError) {
      // print('Sent Message Error : ' + onError.toString());
      emit(SendMessagesErrorState());
    });
  }

  List<GroupUserModel> groupUsers = [];

  void getGroupUsers({
    required String chatType,
    required String id,
  }) {
    FirebaseDatabase.instance
        .ref('chats/$chatType/$id/users')
        .onValue
        .listen((event) {
      groupUsers = [];
      event.snapshot.children.forEach((element) {
        groupUsers.add(
            GroupUserModel.fromJson(element.value as Map<dynamic, dynamic>));
      });
      emit(GetGroupUsersSuccessState());
    });
  }

  Future<void> logOut(context) async {
    showToast(text: getLang(context).login_again, state: ToastStates.SUCCESS);
    await clearHive();
    navigateAndFinish(context, SplashScreen());
  }

  // Replace this with your actual date string
  String formatDate({required String dateString}) {
    DateTime dateTime = DateTime.parse(dateString);
    // Format the date in the desired pattern
    String pattern = 'ha-dd-MM-yyyy';
    String formattedDate = DateFormat(pattern).format(dateTime);
    return formattedDate;
  }

  String formatDateWorkShop({required String dateString}) {
    DateTime dateTime = DateTime.parse(dateString);
    // Format the date in the desired pattern
    String pattern = 'dd-MM-yyyy';
    String formattedDate = DateFormat(pattern).format(dateTime);
    return formattedDate;
  }

  String formatDateTime(String dateString) {
    try {
      DateTime dateTime = DateFormat('dd-MM-yyyy hh:mm').parse(dateString);
      // Format the date in the desired pattern
      String pattern = 'h:mm a dd-MM-yyyy';
      String formattedDate = DateFormat(pattern).format(dateTime);
      return formattedDate;
    } catch (e) {
      print(e);
      DateTime dateTime = DateFormat('dd-MM-yyyy hh:mmaa').parse(dateString);
      // Format the date in the desired pattern
      String pattern = 'h:mm a dd-MM-yyyy';
      String formattedDate = DateFormat(pattern).format(dateTime);
      return formattedDate;
    }
    // Parse the date string to a DateTime object
  }
}
