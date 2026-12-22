import 'package:chefchaoun_app/Modules/MyCourseContent/Video_Player/video_player_both_widget.dart';
import 'package:chefchaoun_app/Modules/MyCourseContent/write_review.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:chefchaoun_app/Shared/Cubit/cubit.dart';
import 'package:chefchaoun_app/Shared/Style/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:video_player/video_player.dart';

class MyCourseContent extends StatefulWidget {
  const MyCourseContent({Key? key}) : super(key: key);
  @override
  State<MyCourseContent> createState() => _MyCourseContentState();
}

class _MyCourseContentState extends State<MyCourseContent> {
  VideoPlayerController? _controller;
  bool _playArea = false;
  bool _isPlaying = false;
  bool _disposed = false;
  int _isPlayingIndex = -1;
  var _onUpdateControllerTime;
  Duration? _duration;
  Duration? _position;
  var _progress = 0.0;

  Widget _playView(BuildContext context) {
    final controller = _controller;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: VideoPlayerBothWidget(
        controller: controller!,
      ),
    );
  }

  Widget _controlView(BuildContext context) {
    final noMute = (_controller!.value.volume) > 0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 40,
          width: widthResponsive(
            context,
            1,
          ),
          margin: const EdgeInsets.only(bottom: 5),
          color: AppCubit.get(context).isDark ? secondaryColor : primaryColor,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  if (noMute) {
                    _controller!.setVolume(0);
                  } else {
                    _controller!.setVolume(1.0);
                  }
                  setState(() {});
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Container(
                    decoration:
                        const BoxDecoration(shape: BoxShape.circle, boxShadow: [
                      BoxShadow(
                        offset: Offset(0.0, 0.0),
                        blurRadius: 4.0,
                        color: Color.fromARGB(50, 0, 0, 0),
                      )
                    ]),
                    child: Icon(
                      noMute ? Icons.volume_up : Icons.volume_off,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              MaterialButton(
                onPressed: () async {
                  final index = _isPlayingIndex - 1;
                  if (index >= 0 && AppCubit.get(context).videos.length >= 0) {
                    _initializeVideo(index);
                  } else {
                    debugPrint("No More Videos");
                  }
                },
                child: const Icon(
                  Icons.fast_rewind,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              MaterialButton(
                onPressed: () async {
                  if (_isPlaying) {
                    setState(() {
                      _isPlaying = false;
                    });
                    _controller!.pause();
                  } else {
                    setState(() {
                      _isPlaying = true;
                    });
                    _controller!.play();
                  }
                },
                child: Icon(
                  _isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              MaterialButton(
                onPressed: () async {
                  final index = _isPlayingIndex + 1;
                  if (index <= AppCubit.get(context).videos.length - 1) {
                    _initializeVideo(index);
                  } else {
                    debugPrint("No More Videos");
                  }
                },
                child: const Icon(
                  Icons.fast_forward,
                  color: Colors.white,
                  size: 36,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _onControllerUpdate() async {
    if (_disposed) {
      return;
    }
    _onUpdateControllerTime = 0;
    final now = DateTime.now().millisecondsSinceEpoch;
    if (_onUpdateControllerTime > now) {
      return;
    }
    _onUpdateControllerTime = now + 500;
    final controller = _controller;
    if (controller == null) {
      debugPrint("Controller is null");
      return;
    }
    if (!controller.value.isInitialized) {
      debugPrint("Controller can not be initialized");
      return;
    }

    if (_duration == null) {
      _duration = _controller!.value.duration;
    }
    var duration = _duration;
    if (duration == null) return;
    var position = await controller.position;
    _position = position;
    final playing = controller.value.isPlaying;
    if (playing) {
      if (_disposed) return;
      setState(() {
        _progress = position!.inMicroseconds.ceilToDouble() /
            duration.inMilliseconds.ceilToDouble();
      });
    }
    _isPlaying = playing;
  }

  _initializeVideo(int index) async {
    final controller =
        VideoPlayerController.network(AppCubit.get(context).videos[index]);
    final old = _controller;
    _controller = controller;
    if (old != null) {
      old.removeListener(_onControllerUpdate);
      old.pause();
    }
    setState(() {});
    controller
      ..initialize().then((_) {
        if (old != null) {
          old.dispose();
        }
        _isPlayingIndex = index;
        controller.addListener(_onControllerUpdate);
        controller.play();
        setState(() {});
      });
  }

  _onTapVideo(int index) {
    _initializeVideo(index);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Row(
                children: const [
                  Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
          backgroundColor:
              AppCubit.get(context).isDark ? secondaryColor : primaryColor,
        ),
        body: Container(
          color: AppCubit.get(context).isDark ? secondaryColor : primaryColor,
          child: Column(
            children: [
              !_playArea
                  ? SizedBox(
                      width: double.infinity,
                      height: heightResponsive(
                        context,
                        5,
                      ),
                      child: Center(
                        child: Text(
                          getLang(context).start_your_course,
                          style:
                              Theme.of(context).textTheme.headline1!.copyWith(
                                    color: Colors.white,
                                  ),
                        ),
                      ),
                    )
                  : Column(
                      children: [
                        _playView(context),
                        Directionality(
                            textDirection: TextDirection.ltr,
                            child: _controlView(context)),
                      ],
                    ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20.0),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppCubit.get(context).isDark
                        ? darkBackGroundColor
                        : Colors.white,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(
                        30.0,
                      ),
                      topLeft: Radius.circular(
                        30.0,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Course Name",
                        style: Theme.of(context).textTheme.headline1,
                      ),
                      Row(
                        children: [
                          Text(
                            "5h 30 min. 30 lesson",
                            style: Theme.of(context).textTheme.subtitle1,
                          ),
                          SizedBox(
                            width: widthResponsive(
                              context,
                              30.0,
                            ),
                          ),
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          Text(
                            "3.2",
                            style: Theme.of(context).textTheme.subtitle1,
                          ),
                        ],
                      ),
                      TabBar(
                        tabs: [
                          Tab(
                            child: Text(
                              getLang(context).lessons,
                              style: Theme.of(context).textTheme.headline1,
                            ),
                          ),
                          Tab(
                            child: Text(
                              getLang(context).reviews,
                              style: Theme.of(context).textTheme.headline1,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            _listViewLessons(),
                            _listViewReviews(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _listViewLessons() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(
        vertical: 10.0,
      ),
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: widthResponsive(
                context,
                4.0,
              ),
              height: heightResponsive(
                context,
                8.0,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  15.0,
                ),
                image: DecorationImage(
                  image: NetworkImage(
                    AppCubit.get(context).videosImage[index],
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Lesson Name",
                  style: Theme.of(context).textTheme.bodyText1,
                ),
                Text(
                  "Lesson Duration",
                  style: Theme.of(context).textTheme.subtitle1,
                ),
              ],
            ),
            SizedBox(
              width: widthResponsive(
                context,
                10.0,
              ),
            ),
            CircleAvatar(
              child: IconButton(
                onPressed: () {
                  debugPrint(index.toString());
                  _onTapVideo(index);
                  setState(() {
                    if (!_playArea) {
                      _playArea = true;
                    }
                  });
                },
                icon: const Icon(
                  Icons.play_arrow,
                ),
              ),
            ),
          ],
        );
      },
      separatorBuilder: (context, index) => const Divider(),
      itemCount: AppCubit.get(context).videos.length,
    );
  }

  _listViewReviews() {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(
              vertical: 10.0,
            ),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return SizedBox(
                width: double.infinity,
                height: heightResponsive(
                  context,
                  9.5,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      backgroundImage: NetworkImage(
                        "https://image.freepik.com/free-photo/cheerful-young-sports-man-posing-showing-thumbs-up-gesture_171337-8194.jpg",
                      ),
                      radius: 23.0,
                    ),
                    const SizedBox(
                      width: 15.0,
                    ),
                    SizedBox(
                      width: widthResponsive(
                        context,
                        3.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "اسلام محمد",
                            style:
                                Theme.of(context).textTheme.bodyText1!.copyWith(
                                      fontSize: 14.0,
                                    ),
                          ),
                          const SizedBox(
                            height: 3.0,
                          ),
                          Text(
                            "25-01-2021",
                            style: Theme.of(context).textTheme.caption,
                          ),
                          Expanded(
                            child: Text(
                              "عظيم جدا",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodyText1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    RatingBar.builder(
                      ignoreGestures: true,
                      itemSize: 22,
                      initialRating: 4,
                      itemCount: 5,
                      itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                      itemBuilder: (context, index) {
                        switch (index) {
                          case 0:
                            return const Icon(
                              Icons.sentiment_very_dissatisfied,
                              color: Colors.red,
                            );
                          case 1:
                            return const Icon(
                              Icons.sentiment_dissatisfied,
                              color: Colors.redAccent,
                            );
                          case 2:
                            return const Icon(
                              Icons.sentiment_neutral,
                              color: Colors.amber,
                            );
                          case 3:
                            return const Icon(
                              Icons.sentiment_satisfied,
                              color: Colors.lightGreen,
                            );
                          case 4:
                            return const Icon(
                              Icons.sentiment_very_satisfied,
                              color: Colors.green,
                            );
                          default:
                            return Container();
                        }
                      },
                      onRatingUpdate: (rating) {
                        // _rating = rating;
                      },
                      updateOnDrag: true,
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => Divider(),
            itemCount: 10,
          ),
        ),
        defaultButton(
          cubit: AppCubit.get(context),
          function: () {
            navigateTo(
              context,
              WriteCommentScreen(),
            );
          },
          text: getLang(context).write_your_review,
        ),
      ],
    );
  }

  @override
  void dispose() {
    _disposed = true;
    _controller!.pause();
    _controller!.dispose();
    _controller = null;
    super.dispose();
  }
}
