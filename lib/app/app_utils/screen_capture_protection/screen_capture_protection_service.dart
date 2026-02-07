import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Service to prevent screen capture (screenshots and screen recording)
/// on sensitive screens like Resume View and Demo Video screens.
///
/// Usage:
/// - Call `enableProtection()` when entering a protected screen
/// - Call `disableProtection()` when leaving a protected screen
/// - For iOS, wrap sensitive content with `SecureOverlay` widget

class ScreenCaptureProtectionService {
  static const MethodChannel _channel =
      MethodChannel('com.talent_force_recruiter/screen_capture');

  static final ScreenCaptureProtectionService _instance =
      ScreenCaptureProtectionService._internal();

  factory ScreenCaptureProtectionService() => _instance;

  ScreenCaptureProtectionService._internal();

  /// Observable for iOS screen recording status
  final RxBool isScreenRecording = false.obs;

  /// Observable for screen capture blocked status
  final RxBool isProtectionEnabled = false.obs;

  StreamSubscription? _screenRecordingSubscription;

  /// Enable screen capture protection
  /// - Android: Sets FLAG_SECURE on the window
  /// - iOS: Starts monitoring for screen recording and screenshots
  Future<void> enableProtection() async {
    try {
      if (Platform.isAndroid) {
        await _channel.invokeMethod('enableSecureMode');
      } else if (Platform.isIOS) {
        await _channel.invokeMethod('enableProtection');
        _startScreenRecordingListener();
      }
      isProtectionEnabled.value = true;
      debugPrint('Screen capture protection enabled');
    } catch (e) {
      debugPrint('Error enabling screen capture protection: $e');
    }
  }

  /// Disable screen capture protection
  /// - Android: Clears FLAG_SECURE from the window
  /// - iOS: Stops monitoring for screen recording
  Future<void> disableProtection() async {
    try {
      if (Platform.isAndroid) {
        await _channel.invokeMethod('disableSecureMode');
      } else if (Platform.isIOS) {
        await _channel.invokeMethod('disableProtection');
        _stopScreenRecordingListener();
      }
      isProtectionEnabled.value = false;
      isScreenRecording.value = false;
      debugPrint('Screen capture protection disabled');
    } catch (e) {
      debugPrint('Error disabling screen capture protection: $e');
    }
  }

  /// Start listening for screen recording changes on iOS
  void _startScreenRecordingListener() {
    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'onScreenRecordingChanged':
          isScreenRecording.value = call.arguments as bool;
          if (isScreenRecording.value) {
            _showScreenRecordingWarning();
          }
          break;
        case 'onScreenshotTaken':
          _showScreenshotWarning();
          break;
      }
    });
  }

  /// Stop listening for screen recording changes
  void _stopScreenRecordingListener() {
    _channel.setMethodCallHandler(null);
  }

  /// Show warning when screen recording is detected (iOS)
  void _showScreenRecordingWarning() {
    Get.snackbar(
      'Screen Recording Detected',
      'Screen capture is not allowed for security reasons',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red.shade600,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(10),
      borderRadius: 10,
      icon: const Icon(Icons.warning_amber_rounded, color: Colors.white),
    );
  }

  /// Show warning when screenshot is taken (iOS)
  void _showScreenshotWarning() {
    Get.snackbar(
      'Screenshot Blocked',
      'Screen capture is not allowed for security reasons',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.orange.shade600,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(10),
      borderRadius: 10,
      icon: const Icon(Icons.block, color: Colors.white),
    );
  }

  /// Check if screen is currently being recorded (iOS only)
  Future<bool> checkScreenRecording() async {
    if (Platform.isIOS) {
      try {
        final result = await _channel.invokeMethod('isScreenRecording');
        return result as bool;
      } catch (e) {
        debugPrint('Error checking screen recording: $e');
      }
    }
    return false;
  }
}

/// Mixin to easily add screen capture protection to GetX controllers
mixin ScreenCaptureProtectionMixin on GetxController {
  final ScreenCaptureProtectionService _protectionService =
      ScreenCaptureProtectionService();

  /// Call this in onInit() to enable protection
  void enableScreenCaptureProtection() {
    _protectionService.enableProtection();
  }

  /// Call this in onClose() to disable protection
  void disableScreenCaptureProtection() {
    _protectionService.disableProtection();
  }

  /// Get the screen recording status observable (for iOS)
  RxBool get isScreenRecording => _protectionService.isScreenRecording;

  /// Get the protection enabled status
  RxBool get isProtectionEnabled => _protectionService.isProtectionEnabled;
}

/// Widget to overlay content when screen recording is detected on iOS
/// Wraps sensitive content and shows a blur/block overlay when recording
class SecureOverlay extends StatelessWidget {
  final Widget child;
  final Widget? blockedContent;

  const SecureOverlay({
    super.key,
    required this.child,
    this.blockedContent,
  });

  @override
  Widget build(BuildContext context) {
    final service = ScreenCaptureProtectionService();

    if (!Platform.isIOS) {
      // On Android, FLAG_SECURE handles everything
      return child;
    }

    return Obx(() {
      if (service.isScreenRecording.value) {
        return blockedContent ??
            Container(
              color: Colors.black,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.security,
                      size: 64,
                      color: Colors.white54,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Content Protected',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        'Screen recording is not allowed for security reasons',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
      }
      return child;
    });
  }
}
