import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Cubit/states.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudioScreen extends StatefulWidget {
  const StudioScreen({Key? key}) : super(key: key);

  @override
  State<StudioScreen> createState() => _StudioScreenState();
}

class _StudioScreenState extends State<StudioScreen> {
  AudioPlayer audioPlayer = AudioPlayer();
  List<bool> _isPlayList = [];
  @override
  void dispose() {
    super.dispose();
    audioPlayer.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        for (int i = 0; i < cubit.homeModel!.studio!.studios.length; ++i) {
          _isPlayList.add(false);
        }
        return Scaffold(
          floatingActionButton: ChatComponent(),
          appBar: AppBar(
            title: Text(
              getLang(context).studio,
            ),
            centerTitle: true,
            leading: backScreen(context: context),
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Image.asset(
                  "assets/images/logo.png",
                ),
                SizedBox(
                  height: heightResponsive(
                    context,
                    35.0,
                  ),
                ),
                Text(
                  AppCubit.get(context).language == 'ar'
                      ? 'يهدف إلى تلبية احتياجات الكيانات الاجتماعية من خلال توفير مكان مريح وملهم وفي نفس الوقت مهني حيث يمكنهم العمل في مشاريعهم والبدء في بيئة من التعاون مع الكيانات والمبادرات الأخرى التي لها أرضية مشتركة على أمل التعلم والمشاركة.'
                      : 'It aims to fulfill the needs of social entities by providing a cozy, inspiring and at the same time professional venue where they can work on their projects and start-up in an environment of collaboration with other entities and initiatives that have common grounds in hopes for learning and sharing.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyText1,
                ),
                const SizedBox(
                  height: 20.0,
                ),
                Container(
                  padding: const EdgeInsets.all(
                    20.0,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      15.0,
                    ),
                    color: AppCubit.get(context).isDark
                        ? secondaryColor
                        : primaryColor,
                  ),
                  child: ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => buildSoundItem(
                      context: context,
                      soundTitle: cubit.homeModel!.studio!.studios[index].title
                          .toString(),
                      soundFile: cubit.homeModel!.studio!.studios[index].sound
                          .toString(),
                      index: index,
                    ),
                    separatorBuilder: (context, index) => const Divider(
                      color: Colors.grey,
                    ),
                    itemCount: cubit.homeModel!.studio!.studios.length,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildSoundItem({
    required String soundTitle,
    required String soundFile,
    required BuildContext context,
    required int index,
  }) =>
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            soundTitle,
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  color: AppCubit.get(context).isDark
                      ? Colors.black
                      : Colors.white,
                ),
          ),
          InkWell(
            onTap: () async {
              if (!_isPlayList[index]) {
                await audioPlayer.play(UrlSource(soundFile)).then((_) {
                  setState(() {
                    for (int i = 0;
                        i <
                            AppCubit.get(context)
                                .homeModel!
                                .studio!
                                .studios
                                .length;
                        i++) {
                      _isPlayList[i] = false;
                    }
                    _isPlayList[index] = true;
                  });
                });
              } else {
                await audioPlayer.pause().then((_) {
                  setState(() {
                    _isPlayList[index] = false;
                  });
                });
              }
            },
            child: CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(
                _isPlayList[index] ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
              ),
            ),
          ),
        ],
      );
}
