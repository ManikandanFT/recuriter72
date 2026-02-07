import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../../../../app_exports/app_exports.dart';
import '../controller/demo_introduction_screen_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../../../../app_exports/app_exports.dart';
import '../controller/demo_introduction_screen_controller.dart';

class DemoIntroductionScreenView extends GetView<DemoIntroductionScreenController> {
  const DemoIntroductionScreenView({super.key});

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: controller.videoType.value == 'demoClass'
        ? null // 🚫 demo class → no appbar
        : AppCustomAppbarWidget(
      title: AppStrings.demoIntroduction,
      onBackTap: Get.back,
      showBackButton: true,
    ),
      body: Obx(() {
        if (!controller.isInitialized.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        }

        final videoController = controller.videoPlayerController;

        if (!videoController.value.isInitialized) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            /// ✅ Video Player - CRITICAL: This widget is stable and doesn't rebuild
            Center(
              child: AspectRatio(
                aspectRatio: videoController.value.aspectRatio,
                child: VideoPlayer(videoController),
              ),
            ),

            /// ✅ Buffering indicator
            if (controller.isBuffering.value)
              const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                  strokeWidth: 3,
                ),
              ),

            /// ✅ Tap to toggle controls - transparent overlay
            Positioned.fill(
              child: GestureDetector(
                onTap: controller.toggleControls,
                behavior: HitTestBehavior.translucent,
                child: Container(color: Colors.transparent),
              ),
            ),



            /// ✅ Top controls bar
            if (controller.showControls.value)
              _TopControlsBar(controller: controller),

            /// ✅ Bottom controls bar
            if (controller.showControls.value)
              _BottomControlsBar(
                controller: controller,
                formatDuration: formatDuration,
              ),
          ],
        );
      }),
    );
  }
}


/// ✅ Top controls bar widget
class _TopControlsBar extends StatelessWidget {
  final DemoIntroductionScreenController controller;

  const _TopControlsBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 30,
      left: 0,
      right: 0,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withOpacity(0.7),
              Colors.transparent,
            ],
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Mute/Unmute button - wrapped properly to avoid overflow
            SizedBox(
              width: 48,
              height: 48,
              child: Obx(() {
                // ✅ Use GetX observable instead of VideoPlayerController value
                final volume = controller.currentVolume.value;

                return Material(
                  color: Colors.black.withOpacity(0.5),
                  shape: const CircleBorder(),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: controller.toggleMute,
                    icon: Icon(
                      volume > 0 ? Icons.volume_up : Icons.volume_off,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

/// ✅ Bottom controls bar widget
class _BottomControlsBar extends StatelessWidget {
  final DemoIntroductionScreenController controller;
  final String Function(Duration) formatDuration;

  const _BottomControlsBar({
    required this.controller,
    required this.formatDuration,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withOpacity(0.8),
              Colors.transparent,
            ],
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Progress bar with timestamps
            _VideoProgressBar(
              controller: controller,
              formatDuration: formatDuration,
            ),
            const SizedBox(height: 12),

            /// Playback controls
            _PlaybackControls(controller: controller),
          ],
        ),
      ),
    );
  }
}

/// ✅ Video progress bar widget
class _VideoProgressBar extends StatelessWidget {
  final DemoIntroductionScreenController controller;
  final String Function(Duration) formatDuration;

  const _VideoProgressBar({
    required this.controller,
    required this.formatDuration,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final videoController = controller.videoPlayerController;
      final position = Duration(
        milliseconds: controller.currentPosition.value.toInt(),
      );
      final duration = videoController.value.duration;

      return Row(
        children: [
          /// Current time
          Text(
            formatDuration(position),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),

          /// Slider
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 3.0,
                thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: 7.0,
                ),
                overlayShape: const RoundSliderOverlayShape(
                  overlayRadius: 16.0,
                ),
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: Colors.white24,
                thumbColor: AppColors.primary,
                overlayColor: AppColors.primary.withOpacity(0.3),
              ),
              child: Slider(
                min: 0,
                max: duration.inMilliseconds.toDouble(),
                value: controller.currentPosition.value.clamp(
                  0.0,
                  duration.inMilliseconds.toDouble(),
                ),
                onChanged: (value) {
                  controller.seekTo(Duration(milliseconds: value.toInt()));
                },
              ),
            ),
          ),
          const SizedBox(width: 8),

          /// Total duration
          Text(
            formatDuration(duration),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    });
  }
}

/// ✅ Playback controls widget
class _PlaybackControls extends StatelessWidget {
  final DemoIntroductionScreenController controller;

  const _PlaybackControls({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        /// Rewind 10s
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(
              Icons.replay_10,
              color: Colors.white,
              size: 32,
            ),
            onPressed: controller.seekBackward,
          ),
        ),
        const SizedBox(width: 24),

        /// Play/Pause - Wrapped in Obx to react to isPlaying changes
        SizedBox(
          width: 64,
          height: 64,
          child: Obx(
                () {
              // Access observable first to register it with GetX
              final isPlaying = controller.isPlaying.value;

              return IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(
                  isPlaying
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_filled,
                  color: Colors.white,
                  size: 56,
                ),
                onPressed: controller.togglePlayPause,
              );
            },
          ),
        ),
        const SizedBox(width: 24),

        /// Forward 10s
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(
              Icons.forward_10,
              color: Colors.white,
              size: 32,
            ),
            onPressed: controller.seekForward,
          ),
        ),
      ],
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:video_player/video_player.dart';
// import '../../../../app_exports/app_exports.dart';
// import '../controller/demo_introduction_screen_controller.dart';
//
// class DemoIntroductionScreenView extends GetView<DemoIntroductionScreenController> {
//   const DemoIntroductionScreenView({super.key});
//
//   String formatDuration(Duration duration) {
//     String twoDigits(int n) => n.toString().padLeft(2, '0');
//     final minutes = twoDigits(duration.inMinutes.remainder(60));
//     final seconds = twoDigits(duration.inSeconds.remainder(60));
//     return "$minutes:$seconds";
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppCustomAppbarWidget(
//         title: AppStrings.demoIntroduction,
//         onBackTap: Get.back,
//         showBackButton: true,
//       ),
//       body: Obx(() {
//         if (!controller.isInitialized.value) {
//           return const Center(
//             child: CircularProgressIndicator(
//               color: AppColors.primary,
//             ),
//           );
//         }
//
//         final videoController = controller.videoPlayerController;
//
//         if (!videoController.value.isInitialized) {
//           return const Center(
//             child: CircularProgressIndicator(
//               color: AppColors.primary,
//             ),
//           );
//         }
//
//         // ✅ CRITICAL: Build video widget ONCE and keep it stable
//         return Stack(
//           children: [
//             /// ✅ Video layer - NEVER REBUILDS
//             Positioned.fill(
//               child: Center(
//                 child: AspectRatio(
//                   aspectRatio: videoController.value.aspectRatio,
//                   child: VideoPlayer(videoController),
//                 ),
//               ),
//             ),
//
//             /// ✅ Transparent touch layer
//             Positioned.fill(
//               child: GestureDetector(
//                 onTap: controller.toggleControls,
//                 behavior: HitTestBehavior.translucent,
//                 child: Container(
//                   color: Colors.transparent,
//                 ),
//               ),
//             ),
//
//             /// Top-right: Mute/Unmute
//             if (controller.showControls.value)
//               Positioned(
//                 top: 16,
//                 right: 16,
//                 child: Material(
//                   color: Colors.black.withOpacity(0.5),
//                   shape: const CircleBorder(),
//                   child: IconButton(
//                     onPressed: controller.toggleMute,
//                     icon: Icon(
//                       videoController.value.volume > 0
//                           ? Icons.volume_up
//                           : Icons.volume_off,
//                       color: Colors.white,
//                       size: 30,
//                     ),
//                   ),
//                 ),
//               ),
//
//             /// Bottom controls
//             if (controller.showControls.value)
//               Positioned(
//                 bottom: 0,
//                 left: 0,
//                 right: 0,
//                 child: Container(
//                   color: Colors.black.withOpacity(0.6),
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 12, vertical: 8),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       /// Slider + timings
//                       Row(
//                         children: [
//                           Text(
//                             formatDuration(videoController.value.position),
//                             style: const TextStyle(
//                                 color: Colors.white, fontSize: 12),
//                           ),
//                           Expanded(
//                             child: SliderTheme(
//                               data: SliderTheme.of(context).copyWith(
//                                 trackHeight: 2.0,
//                                 thumbShape: const RoundSliderThumbShape(
//                                     enabledThumbRadius: 6.0),
//                                 overlayShape: const RoundSliderOverlayShape(
//                                     overlayRadius: 14.0),
//                               ),
//                               child: Slider(
//                                 min: 0,
//                                 max: videoController.value.duration
//                                     .inMilliseconds
//                                     .toDouble(),
//                                 value: controller.currentPosition.value.clamp(
//                                   0.0,
//                                   videoController.value.duration
//                                       .inMilliseconds
//                                       .toDouble(),
//                                 ),
//                                 onChanged: (value) {
//                                   videoController.seekTo(
//                                       Duration(milliseconds: value.toInt()));
//                                 },
//                                 activeColor: AppColors.primary,
//                                 inactiveColor: Colors.white24,
//                               ),
//                             ),
//                           ),
//                           Text(
//                             formatDuration(videoController.value.duration),
//                             style: const TextStyle(
//                                 color: Colors.white, fontSize: 12),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 8),
//
//                       /// Play / Forward / Backward
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           IconButton(
//                             icon: const Icon(Icons.replay_10,
//                                 color: Colors.white, size: 36),
//                             onPressed: controller.seekBackward,
//                           ),
//                           const SizedBox(width: 20),
//                           IconButton(
//                             icon: Icon(
//                               controller.isPlaying.value
//                                   ? Icons.pause_circle_filled
//                                   : Icons.play_circle_filled,
//                               color: Colors.white,
//                               size: 64,
//                             ),
//                             onPressed: controller.togglePlayPause,
//                           ),
//                           const SizedBox(width: 20),
//                           IconButton(
//                             icon: const Icon(Icons.forward_10,
//                                 color: Colors.white, size: 36),
//                             onPressed: controller.seekForward,
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//           ],
//         );
//       }),
//     );
//   }
// }
//
//
//
