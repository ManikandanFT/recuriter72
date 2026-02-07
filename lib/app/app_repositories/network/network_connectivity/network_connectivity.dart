/*
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import '../../../app_widgets/app_custom_network_widget/app_custom_network_widget.dart';

class PendingRequest {
  final Future<void> Function() request;
  final String tag;

  PendingRequest({required this.request, required this.tag});
}

class NetworkConnectivity extends GetxController {
  final Connectivity _connectivity = Connectivity();
  final List<PendingRequest> _pendingRequests = [];
  bool _isOnline = true;

  @override
  void onInit() {
    super.onInit();
    _listenNetworkChanges();
  }

  void _listenNetworkChanges() {
    _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      // Check if any connection is active
      _isOnline = results.any((r) => r != ConnectivityResult.none);

      if (_isOnline) {
        NoInternetDialog.close(); // Close dialog automatically
        processPendingRequests(); // Retry queued requests
      } else {
        Future.microtask(() => NoInternetDialog.show()); // Show dialog offline
      }
    });
  }
  /// Add request to queue (avoids duplicates by tag)
  void addRequest(Future<void> Function() request, String tag) {
    final exists = _pendingRequests.any((p) => p.tag == tag);
    if (!exists) {
      _pendingRequests.add(PendingRequest(request: request, tag: tag));
    }
  }

  /// Retry queued requests when online
  Future<void> processPendingRequests() async {
    while (_pendingRequests.isNotEmpty) {
      final pending = _pendingRequests.removeAt(0);
      try {
        await pending.request();
      } catch (_) {
        addRequest(pending.request, pending.tag);
      }
    }
  }

  bool get isOnline => _isOnline;
}


*/
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_widgets/app_custom_network_widget/app_custom_network_widget.dart';

class PendingRequest {
  final Future<void> Function() request;
  final String tag;

  PendingRequest({required this.request, required this.tag});
}

class NetworkConnectivity extends GetxController {
  final Connectivity _connectivity = Connectivity();
  final List<PendingRequest> _pendingRequests = [];

  /// Observable for UI updates
  RxBool isOnline = true.obs;

  @override
  void onInit() {
    super.onInit();
    _checkInitialConnectivity();
    _listenNetworkChanges();
  }

  /// Check connectivity when the app starts
  void _checkInitialConnectivity() async {
    var result = await _connectivity.checkConnectivity();

    if (result != ConnectivityResult.none) {
      isOnline.value = true;
    } else {
      isOnline.value = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        NoInternetDialog.show();
      });
    }

    debugPrint("[NetworkConnectivity] Initial connectivity: $result");
  }

  /// Listen to connectivity changes
  void _listenNetworkChanges() {
    _connectivity.onConnectivityChanged.listen((results) {
      // results is now a List<ConnectivityResult>
      bool previousState = isOnline.value;

      // Consider online if any connection exists
      isOnline.value = results.any((r) => r != ConnectivityResult.none);

      debugPrint("[NetworkConnectivity] Connectivity changed: $results");

      if (isOnline.value && !previousState) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          NoInternetDialog.close();
        });
        processPendingRequests();
      } else if (!isOnline.value && previousState) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          NoInternetDialog.show();
        });
      }
    });
  }

  /// Queue network requests when offline
  void addRequest(Future<void> Function() request, String tag) {
    final exists = _pendingRequests.any((p) => p.tag == tag);
    if (!exists) {
      _pendingRequests.add(PendingRequest(request: request, tag: tag));
      debugPrint("[NetworkConnectivity] Request added to queue: $tag");
    }
  }

  /// Retry queued requests when back online
  Future<void> processPendingRequests() async {
    while (_pendingRequests.isNotEmpty) {
      final pending = _pendingRequests.removeAt(0);
      debugPrint(
        "[NetworkConnectivity] Processing queued request: ${pending.tag}",
      );
      try {
        await pending.request();
        debugPrint("[NetworkConnectivity] Request succeeded: ${pending.tag}");
      } catch (e) {
        debugPrint(
          "[NetworkConnectivity] Request failed, re-adding to queue: ${pending.tag}",
        );
        addRequest(pending.request, pending.tag);
      }
    }
  }
}
