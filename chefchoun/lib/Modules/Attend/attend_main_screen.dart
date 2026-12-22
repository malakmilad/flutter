import 'package:chefchaoun_app/Modules/Attend/meeting_attend_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'individual_attend_screen.dart';

class AttendMainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return DefaultTabController(
          length: 2,
          child: Scaffold(
            floatingActionButton: ChatComponent(),
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(50.0),
              child: AppBar(
                bottom: TabBar(
                  tabs: [
                    Tab(
                      child: Text(
                        getLang(context).shared_area,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                    Tab(
                      child: Text(
                        getLang(context).meeting_room,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            body: TabBarView(
              children: [
                IndividualAttendScreen(),
                MeetingAttendScreen(),
              ],
            ),
          ),
        );
      },
    );
  }
}
