import 'package:chefchaoun_app/Modules/Trips/tickets_screen.dart';
import 'package:chefchaoun_app/Modules/Trips/trips_screen.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Shared/Network/Local/cache_helper.dart';

class TripsMainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    debugPrint(CacheHelper.getData(key: 'notificationToken').toString());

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
                        getLang(context).trips,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                    Tab(
                      child: Text(
                        getLang(context).tickets,
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            body: TabBarView(
              children: [
                TripsScreen(),
                TicketsScreen(),
              ],
            ),
          ),
        );
      },
    );
  }
}
