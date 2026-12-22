import 'package:chefchaoun_app/Modules/MyCourseContent/Video_Player/advanced_overlay_widget.dart';
import 'package:chefchaoun_app/Modules/MyCourseContent/Video_Player/land_scape_mode.dart';
import 'package:chefchaoun_app/Shared/Components/components.dart';
import 'package:flutter/material.dart';

import 'package:video_player/video_player.dart';

class VideoPlayerBothWidget extends StatefulWidget {
  final VideoPlayerController controller;

  const VideoPlayerBothWidget({
    required this.controller,
  });

  @override
  _VideoPlayerBothWidgetState createState() => _VideoPlayerBothWidgetState();
}

class _VideoPlayerBothWidgetState extends State<VideoPlayerBothWidget> {
  Orientation? target;

  @override
  // void initState() {
  //   super.initState();
  //
  //   NativeDeviceOrientationCommunicator()
  //       .onOrientationChanged(useSensor: true)
  //       .listen((event) {
  //     final isPortrait = event == NativeDeviceOrientation.portraitUp;
  //     final isLandscape = event == NativeDeviceOrientation.landscapeLeft ||
  //         event == NativeDeviceOrientation.landscapeRight;
  //     final isTargetPortrait = target == Orientation.portrait;
  //     final isTargetLandscape = target == Orientation.landscape;
  //
  //     if (isPortrait && isTargetPortrait || isLandscape && isTargetLandscape) {
  //       target = null;
  //       SystemChrome.setPreferredOrientations(DeviceOrientation.values);
  //     }
  //   });
  // }

  // void setOrientation(bool isPortrait) {
  //   if (isPortrait) {
  //     Wakelock.disable();
  //     SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
  //   } else {
  //     Wakelock.enable();
  //     SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
  //   }
  // }

  @override
  Widget build(BuildContext context) =>
      widget.controller != null && widget.controller.value.isInitialized
          ? Container(alignment: Alignment.topCenter, child: buildVideo())
          : const Center(child: CircularProgressIndicator());

  Widget buildVideo() => Stack(
        children: <Widget>[
          buildVideoPlayer(),
          Positioned.fill(
            child: AdvancedOverlayWidget(
              controller: widget.controller,
              onClickedFullScreen: () {
                navigateTo(
                  context,
                  LandscapePlayerPage(
                    controller: widget.controller,
                  ),
                );
              },
            ),
          ),
        ],
      );

  Widget buildVideoPlayer() {
    return AspectRatio(
      aspectRatio: widget.controller.value.aspectRatio,
      child: VideoPlayer(widget.controller),
    );

    // return buildFullScreen(child: video);
  }

  // Widget buildFullScreen({
  //   required Widget child,
  // }) {
  //   final size = widget.controller.value.size;
  //   final width = size?.width ?? 0;
  //   final height = size?.height ?? 0;
  //
  //   return FittedBox(
  //     fit: BoxFit.cover,
  //     child: SizedBox(width: width, height: height, child: child),
  //   );
  // }
}
