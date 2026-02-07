import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../../app_utils/screen_capture_protection/screen_capture_protection_service.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';



class DemoIntroductionScreenController extends GetxController
    with ScreenCaptureProtectionMixin {
  late VideoPlayerController videoPlayerController;

  // Observable states
  var isInitialized = false.obs;
  var showControls = true.obs;
  var currentPosition = 0.0.obs;
  var isPlaying = false.obs;
  var isBuffering = false.obs;
  var currentVolume = 1.0.obs;

  // Timer for auto-hiding controls
  Timer? _controlsTimer;

  // Listener for video updates
  VoidCallback? _videoListener;

  final RxString videoType = ''.obs;



  // @override
  // void onInit() {
  //   super.onInit();
  //   enableScreenCaptureProtection();
  //
  //   final args = Get.arguments;
  //   final String videoUrl = args?['videoURL'] ?? '';
  //
  //   if (videoUrl.isEmpty) {
  //     showStyledErrorSnackBar("Video URL not found");
  //     Get.back();
  //     return;
  //   }
  //
  //   initializeVideo(videoURl: videoUrl);
  // }

  // @override
  // void onInit() {
  //   super.onInit();
  //   enableScreenCaptureProtection();
  //   final String videoUrl = Get.arguments['videoURl'];
  //   initializeVideo(videoURl: videoUrl);
  // }

  @override
  void onInit() {
    super.onInit();
    enableScreenCaptureProtection();

    final args = Get.arguments;

    final String videoUrl = args?['videoURL'] ?? '';
    videoType.value = args?['videoType'] ?? 'intro';

    if (videoUrl.isEmpty) {
      showStyledErrorSnackBar("Video URL not found");
      Get.back();
      return;
    }

    initializeVideo(videoURl: videoUrl);
  }


  Future<void> initializeVideo({required String videoURl}) async {
    try {
      // Create video controller with optimized settings
      videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(videoURl.replaceFirst("http://", "https://")),
        videoPlayerOptions: VideoPlayerOptions(
          mixWithOthers: false,
          allowBackgroundPlayback: false,
        ),
      );

      // Set playback speed to normal (important for smoothness)
      await videoPlayerController.setPlaybackSpeed(1.0);

      // Initialize the video
      await videoPlayerController.initialize();

      // Set initial volume
      await videoPlayerController.setVolume(1.0);
      currentVolume.value = 1.0;

      // Mark as initialized
      isInitialized.value = true;

      // Setup listener ONCE with optimized logic
      _setupVideoListener();

      // Start playing
      await videoPlayerController.play();
      isPlaying.value = true;

      // Auto-hide controls after 3 seconds
      _startControlsTimer();

    } catch (e) {
      debugPrint('Error initializing video: $e');
      Get.snackbar(
        'Error',
        'Failed to load video',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// ✅ Optimized video listener - updates only when needed
  void _setupVideoListener() {
    _videoListener = () {
      if (!videoPlayerController.value.isInitialized) return;

      final value = videoPlayerController.value;

      // Update position (throttled by video player's own update rate)
      final newPosition = value.position.inMilliseconds.toDouble();
      if ((newPosition - currentPosition.value).abs() > 100) {
        // Only update if change is significant (> 100ms)
        currentPosition.value = newPosition;
      }

      // Update playing state only if changed
      if (isPlaying.value != value.isPlaying) {
        isPlaying.value = value.isPlaying;
      }

      // Update buffering state only if changed
      if (isBuffering.value != value.isBuffering) {
        isBuffering.value = value.isBuffering;
      }

      // Update volume state only if changed
      if (currentVolume.value != value.volume) {
        currentVolume.value = value.volume;
      }

      // Auto-pause at end
      if (value.position >= value.duration && value.duration.inMilliseconds > 0) {
        if (isPlaying.value) {
          videoPlayerController.pause();
          videoPlayerController.seekTo(Duration.zero);
        }
      }
    };

    videoPlayerController.addListener(_videoListener!);
  }

  /// ✅ Toggle controls with auto-hide
  void toggleControls() {
    if (!isInitialized.value) return;

    showControls.value = !showControls.value;

    if (showControls.value) {
      _startControlsTimer();
    } else {
      _cancelControlsTimer();
    }
  }

  /// ✅ Start timer to auto-hide controls
  void _startControlsTimer() {
    _cancelControlsTimer();
    _controlsTimer = Timer(const Duration(seconds: 3), () {
      if (showControls.value && isPlaying.value) {
        showControls.value = false;
      }
    });
  }

  /// ✅ Cancel control timer
  void _cancelControlsTimer() {
    _controlsTimer?.cancel();
    _controlsTimer = null;
  }

  /// ✅ Smooth play/pause toggle
  Future<void> togglePlayPause() async {
    if (!isInitialized.value) return;

    try {
      if (videoPlayerController.value.isPlaying) {
        await videoPlayerController.pause();
        _cancelControlsTimer(); // Keep controls visible when paused
      } else {
        await videoPlayerController.play();
        _startControlsTimer(); // Auto-hide controls when playing
      }
    } catch (e) {
      debugPrint('Error toggling play/pause: $e');
    }
  }

  /// ✅ Smooth seek forward
  Future<void> seekForward() async {
    if (!isInitialized.value) return;

    try {
      final current = videoPlayerController.value.position;
      final duration = videoPlayerController.value.duration;
      final newPosition = current + const Duration(seconds: 10);

      await videoPlayerController.seekTo(
        newPosition < duration ? newPosition : duration,
      );

      _startControlsTimer();
    } catch (e) {
      debugPrint('Error seeking forward: $e');
    }
  }

  /// ✅ Smooth seek backward
  Future<void> seekBackward() async {
    if (!isInitialized.value) return;

    try {
      final current = videoPlayerController.value.position;
      final newPosition = current - const Duration(seconds: 10);

      await videoPlayerController.seekTo(
        newPosition > Duration.zero ? newPosition : Duration.zero,
      );

      _startControlsTimer();
    } catch (e) {
      debugPrint('Error seeking backward: $e');
    }
  }

  /// ✅ Smooth seek to specific position
  Future<void> seekTo(Duration position) async {
    if (!isInitialized.value) return;

    try {
      await videoPlayerController.seekTo(position);
      _startControlsTimer();
    } catch (e) {
      debugPrint('Error seeking to position: $e');
    }
  }

  /// ✅ Smooth volume toggle
  Future<void> toggleMute() async {
    if (!isInitialized.value) return;

    try {
      if (videoPlayerController.value.volume > 0) {
        await videoPlayerController.setVolume(0);
        currentVolume.value = 0;
      } else {
        await videoPlayerController.setVolume(1.0);
        currentVolume.value = 1.0;
      }
      _startControlsTimer();
    } catch (e) {
      debugPrint('Error toggling mute: $e');
    }
  }

  /// ✅ Set specific volume level
  Future<void> setVolume(double volume) async {
    if (!isInitialized.value) return;

    try {
      final clampedVolume = volume.clamp(0.0, 1.0);
      await videoPlayerController.setVolume(clampedVolume);
      currentVolume.value = clampedVolume;
    } catch (e) {
      debugPrint('Error setting volume: $e');
    }
  }

  /// ✅ Change playback speed
  Future<void> setPlaybackSpeed(double speed) async {
    if (!isInitialized.value) return;

    try {
      await videoPlayerController.setPlaybackSpeed(speed);
    } catch (e) {
      debugPrint('Error setting playback speed: $e');
    }
  }

  @override
  void onClose() {
    // Cancel timers
    _cancelControlsTimer();

    // Disable screen capture protection
    disableScreenCaptureProtection();

    // Remove listener properly
    if (_videoListener != null) {
      videoPlayerController.removeListener(_videoListener!);
    }

    // Dispose video controller
    videoPlayerController.dispose();

    super.onClose();
  }
}


// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:video_player/video_player.dart';
//
// import '../../../../app_utils/screen_capture_protection/screen_capture_protection_service.dart';
//
// class DemoIntroductionScreenController extends GetxController
//     with ScreenCaptureProtectionMixin {
//   late VideoPlayerController videoPlayerController;
//
//   var isInitialized = false.obs;
//   var showControls = true.obs;
//   var currentPosition = 0.0.obs;
//   var isPlaying = false.obs; // ✅ Add this
//
//   @override
//   void onInit() {
//     super.onInit();
//     enableScreenCaptureProtection();
//     final String videoURl = Get.arguments['videoURl'];
//     initializeVideo(videoURl: videoURl);
//   }
//
//   void initializeVideo({required String videoURl}) async {
//     videoPlayerController = VideoPlayerController.networkUrl(
//       Uri.parse(videoURl.replaceFirst("http://", "https://")),
//     );
//
//     await videoPlayerController.initialize();
//     isInitialized.value = true;
//     videoPlayerController.play();
//     isPlaying.value = true;
//
//     /// Update current position reactively
//     videoPlayerController.addListener(() {
//       if (videoPlayerController.value.isInitialized) {
//         currentPosition.value =
//             videoPlayerController.value.position.inMilliseconds.toDouble();
//
//         // Update playing state
//         if (isPlaying.value != videoPlayerController.value.isPlaying) {
//           isPlaying.value = videoPlayerController.value.isPlaying;
//         }
//       }
//     });
//   }
//
//   void toggleControls() {
//     if (!isInitialized.value) return;
//     showControls.value = !showControls.value;
//     if (showControls.value) {
//       Future.delayed(const Duration(seconds: 3), () {
//         if (showControls.isTrue) showControls.value = false;
//       });
//     }
//   }
//
//   void togglePlayPause() {
//     if (!isInitialized.value) return;
//     if (videoPlayerController.value.isPlaying) {
//       videoPlayerController.pause();
//     } else {
//       videoPlayerController.play();
//     }
//   }
//
//   void seekForward() {
//     if (!isInitialized.value) return;
//     final current = videoPlayerController.value.position;
//     final duration = videoPlayerController.value.duration;
//     final newPosition = current + const Duration(seconds: 10);
//     videoPlayerController.seekTo(newPosition < duration ? newPosition : duration);
//   }
//
//   void seekBackward() {
//     if (!isInitialized.value) return;
//     final current = videoPlayerController.value.position;
//     final newPosition = current - const Duration(seconds: 10);
//     videoPlayerController.seekTo(newPosition > Duration.zero ? newPosition : Duration.zero);
//   }
//
//   void toggleMute() {
//     if (!isInitialized.value) return;
//     if (videoPlayerController.value.volume > 0) {
//       videoPlayerController.setVolume(0);
//     } else {
//       videoPlayerController.setVolume(1);
//     }
//   }
//
//   @override
//   void onClose() {
//     disableScreenCaptureProtection();
//     videoPlayerController.removeListener(() {});
//     videoPlayerController.dispose();
//     super.onClose();
//   }
// }
//
