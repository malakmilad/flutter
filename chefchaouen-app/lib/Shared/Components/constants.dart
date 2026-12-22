import 'package:chefchaoun_app/Shared/Network/Remot/dio_helper.dart';
import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:hive/hive.dart';

const String TOKEN_HIVE = 'TOKEN_HIVE';
const String NAME_HIVE = 'NAME_HIVE';
const String MOBILE_HIVE = 'MOBILE_HIVE';
const String PHONE_NUMBER_HIVE = 'PHONE_NUMBER_HIVE';
const String EMAIL_HIVE = 'EMAIL_HIVE';
const String IMAGE_HIVE = 'IMAGE_HIVE';
const String ID_HIVE = 'ID_HIVE';
const String LANG_HIVE = 'LANG_HIVE';

late String? TOKEN = Hive.box(TOKEN_HIVE).get(TOKEN_HIVE, defaultValue: null);
late String? NAME = Hive.box(NAME_HIVE).get(NAME_HIVE, defaultValue: null);
late String? MOBILE =
    Hive.box(MOBILE_HIVE).get(MOBILE_HIVE, defaultValue: null);
late String? PHONENUMBER =
    Hive.box(PHONE_NUMBER_HIVE).get(PHONE_NUMBER_HIVE, defaultValue: null);
late String? EMAIL = Hive.box(EMAIL_HIVE).get(EMAIL_HIVE, defaultValue: null);
late String? IMAGE = Hive.box(IMAGE_HIVE).get(IMAGE_HIVE, defaultValue: null);
late String? ID = Hive.box(ID_HIVE).get(ID_HIVE, defaultValue: null);

Future<void> updateToken() async {
  try {
    String? fireToken = await FirebaseMessaging.instance.getToken();
    Map<String, dynamic> data = {
      'token': TOKEN,
      'user_id': int.parse(ID!),
      'ftoken': fireToken
    };
    DioHelper.postData(
      url: UPDATE_FTOKEN,
      data: data,
    ).then((value) {}).catchError((onError) {});
  } catch (err) {}
}
