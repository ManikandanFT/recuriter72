import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_repositories/model/banner_response_model.dart';
import '../../app_repositories/network/api_service/api_service.dart';
import '../../app_utils/api_constants/api_constants.dart';

/// Controller for managing banner slider state and API calls
class BannerSliderController extends GetxController {
  // Page controller for PageView
  late PageController pageController;

  // Observable state variables
  var currentPage = 0.obs;
  var banners = <BannerItem>[].obs;
  var isLoading = true.obs;
  var hasError = false.obs;
  var errorMessage = ''.obs;

  // Auto-scroll timer
  Timer? _autoScrollTimer;

  // Configuration
  final Duration autoScrollDuration;
  final bool enableAutoScroll;

  BannerSliderController({
    this.autoScrollDuration = const Duration(seconds: 4),
    this.enableAutoScroll = true,
  });

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(
      initialPage: 0,
      viewportFraction: 1.0,
    );
    fetchBanners();
  }

  @override
  void onClose() {
    _stopAutoScroll();
    pageController.dispose();
    super.onClose();
  }

  /// Fetch banners from API
  Future<void> fetchBanners() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      await apiService.performGetRequest<BannerResponse>(
        endPoint: ApiConstants.recruiterBannersEndpoint,
        successFromJson: (data) {
          final response = BannerResponse.fromJson(data);
          if (response.status == 'Success' && response.banners.isNotEmpty) {
            banners.assignAll(response.banners);
            // Start auto-scroll after loading banners
            if (enableAutoScroll && banners.length > 1) {
              _startAutoScroll();
            }
          } else {
            hasError.value = true;
            errorMessage.value = 'No banners available';
          }
          return response;
        },
        errorFromJson: (error) {
          hasError.value = true;
          errorMessage.value = error['message'] ?? 'Failed to load banners';
          return BannerResponse.error(error);
        },
      );
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'Failed to load banners';
      debugPrint('Banner fetch error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresh banners
  Future<void> refreshBanners() async {
    _stopAutoScroll();
    currentPage.value = 0;
    if (pageController.hasClients) {
      pageController.jumpToPage(0);
    }
    await fetchBanners();
  }

  /// Update current page index
  void onPageChanged(int index) {
    currentPage.value = index;
  }

  /// Navigate to specific page
  void goToPage(int index) {
    if (pageController.hasClients) {
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Start auto-scrolling
  void _startAutoScroll() {
    _stopAutoScroll();
    _autoScrollTimer = Timer.periodic(autoScrollDuration, (_) {
      if (banners.isEmpty || !pageController.hasClients) return;

      int nextPage = currentPage.value + 1;
      if (nextPage >= banners.length) {
        nextPage = 0;
      }

      pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  /// Stop auto-scrolling
  void _stopAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
  }

  /// Pause auto-scroll (e.g., when user is interacting)
  void pauseAutoScroll() {
    _stopAutoScroll();
  }

  /// Resume auto-scroll
  void resumeAutoScroll() {
    if (enableAutoScroll && banners.length > 1) {
      _startAutoScroll();
    }
  }
}
