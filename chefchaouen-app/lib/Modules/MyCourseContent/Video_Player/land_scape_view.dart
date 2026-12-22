import 'package:chefchaoun_app/Modules/MyCourseContent/Video_Player/advanced_overlay_widget.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerFullscreenWidget extends StatelessWidget {
  final VideoPlayerController controller;

  VideoPlayerFullscreenWidget({
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: controller.value.isInitialized
          ? Container(
              alignment: Alignment.topCenter,
              child: buildVideo(context),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }

  Widget buildVideo(context) => Stack(
        fit: StackFit.expand,
        children: <Widget>[
          buildVideoPlayer(),
          AdvancedOverlayWidget(
            controller: controller,
            onClickedFullScreen: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );

  Widget buildVideoPlayer() => buildFullScreen(
        child: AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: VideoPlayer(controller),
        ),
      );

  Widget buildFullScreen({
    required Widget child,
  }) {
    final size = controller.value.size;
    final width = size.width;
    final height = size.height;
    return FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(width: width, height: height, child: child),
    );
  }
}
