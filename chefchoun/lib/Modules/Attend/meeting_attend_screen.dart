import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Components/constants.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:group_button/group_button.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:qrscan/qrscan.dart' as scanner;
import 'package:rflutter_alert/rflutter_alert.dart';

import '../qr_code_scanner/scanner.dart';

List<String> roomNameList = [
  'room 1',
  'room 2',
  'room 3',
  'room 4',
];

String selectedRoom = roomNameList[0];

class MeetingAttendScreen extends StatefulWidget {
  @override
  State<MeetingAttendScreen> createState() => _MeetingAttendScreenState();
}

class _MeetingAttendScreenState extends State<MeetingAttendScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AppCubit()
        ..checkStatus(2, context)
        ..getRooms(2),
      child: BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AppCubit.get(context);

          return TOKEN == null
              ? LoginFirst(cubit)
              : SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: defaultButton(
                                buttonColor:
                                    cubit.meetingRoom && cubit.loadingRoom
                                        ? Colors.grey
                                        : Colors.green,
                                cubit: cubit,
                                function: () async {
                                  if (cubit.loadingRoom) return;
                                  if (cubit.meetingRoom) return;
                                  if (await Permission.camera
                                      .request()
                                      .isGranted) {
                                    String? code =
                                        await navigateTo(context, QRViewPage());
                                    // String? code = await scanner.scan();
                                    if (code == null) {
                                      return;
                                    }
                                    // String? code = 'jsdkh3232';
                                    Alert(
                                        context: context,
                                        title: getLang(context).choses_room,
                                        content: Column(
                                          children: <Widget>[
                                            GroupButton(
                                              isRadio: true,
                                              onSelected: (val, index,
                                                      isSelected) =>
                                                  selectedRoom =
                                                      cubit.roomsName[index],
                                              buttons: cubit.roomsName,
                                            )
                                          ],
                                        ),
                                        buttons: [
                                          DialogButton(
                                            color: Colors.transparent,
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: Text(
                                              getLang(context).cancel,
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 20),
                                            ),
                                          ),
                                          DialogButton(
                                            color: primaryColor,
                                            onPressed: () {
                                              Navigator.pop(context);
                                              cubit.checkIn(context, 2, code,
                                                  selectedRoom);
                                            },
                                            child: Text(
                                              getLang(context).ok,
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 20),
                                            ),
                                          )
                                        ]).show();
                                  }
                                },
                                text: getLang(context).attendance_registration,
                              ),
                            ),
                            SizedBox(
                              width: widthResponsive(
                                context,
                                25.0,
                              ),
                            ),
                            Expanded(
                              child: defaultButton(
                                buttonColor: cubit.meetingRoom
                                    ? Colors.red
                                    : Colors.grey,
                                cubit: cubit,
                                function: () async {
                                  if (!cubit.meetingRoom) return;
                                  if (await Permission.camera
                                      .request()
                                      .isGranted) {
                                    String? code =
                                        await navigateTo(context, QRViewPage());
                                    // String? code = await scanner.scan();
                                    // String? code = 'dafwqrwerwe';
                                    if (code == null) {
                                      return;
                                    }
                                    cubit.checkOut(context, 2, code);
                                  }
                                },
                                text: getLang(context).check_out,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: heightResponsive(
                            context,
                            50.0,
                          ),
                        ),
                        cubit.meetingRoom
                            ? Text(
                                getLang(context).room_registered,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green),
                              )
                            : const Center(),
                        cubit.loadingRoom
                            ? const Center(
                                child: CircularProgressIndicator(),
                              )
                            : ListView.separated(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context, index) => buildRoomItem(
                                  cubit: cubit,
                                  context: context,
                                  roomImage: cubit
                                      .roomsMeetingModels!.rooms[index].image!,
                                  roomName: cubit.language == 'ar'
                                      ? cubit.roomsMeetingModels!.rooms[index]
                                          .title_ar!
                                      : cubit.roomsMeetingModels!.rooms[index]
                                          .title!,
                                  roomPrice: cubit
                                      .roomsMeetingModels!.rooms[index].price
                                      .toString(),
                                  content: cubit.language == 'ar'
                                      ? cubit.roomsMeetingModels!.rooms[index]
                                          .content_ar!
                                      : cubit.roomsMeetingModels!.rooms[index]
                                          .content!,
                                ),
                                separatorBuilder: (context, index) => SizedBox(
                                  height: heightResponsive(
                                    context,
                                    55.0,
                                  ),
                                ),
                                itemCount:
                                    cubit.roomsMeetingModels!.rooms.length,
                              ),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}
