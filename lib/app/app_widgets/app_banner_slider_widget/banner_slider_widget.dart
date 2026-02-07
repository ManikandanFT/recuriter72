import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../app_utils/app_colors/app_colors.dart';
import 'banner_slider_controller.dart';

/// A modern, professional banner slider widget for recruiter dashboard
///
/// Features:
/// - Horizontal PageView carousel
/// - Dynamic API-driven banners
/// - Rounded corners with soft shadow
/// - Smooth animated page indicators
/// - Loading state with shimmer effect
/// - Broken image fallback
/// - Auto-scroll with pause on interaction
class BannerSliderWidget extends StatelessWidget {
  final double height;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final Duration autoScrollDuration;
  final bool enableAutoScroll;
  final String? tag;

  const BannerSliderWidget({
    super.key,
    this.height = 160,
    this.borderRadius = 16,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.autoScrollDuration = const Duration(seconds: 4),
    this.enableAutoScroll = true,
    this.tag,
  });

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final controller = Get.put(
      BannerSliderController(
        autoScrollDuration: autoScrollDuration,
        enableAutoScroll: enableAutoScroll,
      ),
      tag: tag,
    );

    return Obx(() {
      // Loading state
      if (controller.isLoading.value) {
        return _buildLoadingState();
      }

      // Error state or empty banners
      if (controller.hasError.value || controller.banners.isEmpty) {
        return const SizedBox.shrink();
      }

      // Banner slider
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Banner PageView
          Padding(
            padding: padding,
            child: GestureDetector(
              onPanDown: (_) => controller.pauseAutoScroll(),
              onPanEnd: (_) => controller.resumeAutoScroll(),
              onPanCancel: () => controller.resumeAutoScroll(),
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(borderRadius),
                  child: PageView.builder(
                    controller: controller.pageController,
                    onPageChanged: controller.onPageChanged,
                    itemCount: controller.banners.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final banner = controller.banners[index];
                      return _BannerItem(
                        imageUrl: banner.bannerImage,
                        borderRadius: borderRadius,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Page indicator dots
          if (controller.banners.length > 1)
            _PageIndicator(
              itemCount: controller.banners.length,
              currentIndex: controller.currentPage.value,
              onDotTap: controller.goToPage,
            ),
        ],
      );
    });
  }

  /// Loading shimmer state
  Widget _buildLoadingState() {
    return Padding(
      padding: padding,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          color: AppColors.lightgrey,
        ),
        child: const Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
            strokeWidth: 2.5,
          ),
        ),
      ),
    );
  }
}

/// Individual banner item with image loading
class _BannerItem extends StatelessWidget {
  final String imageUrl;
  final double borderRadius;

  const _BannerItem({
    required this.imageUrl,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      placeholder: (context, url) => Container(
        color: AppColors.lightgrey,
        child: const Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
            strokeWidth: 2,
          ),
        ),
      ),
      errorWidget: (context, url, error) => _BrokenImageFallback(
        borderRadius: borderRadius,
      ),
    );
  }
}

/// Fallback widget for broken/failed images
class _BrokenImageFallback extends StatelessWidget {
  final double borderRadius;

  const _BrokenImageFallback({
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.primary.withOpacity(0.05),
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_not_supported_outlined,
              size: 40,
              color: AppColors.text.withOpacity(0.5),
            ),
            const SizedBox(height: 8),
            Text(
              'Image unavailable',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.text.withOpacity(0.5),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Animated page indicator with elongated active dot
class _PageIndicator extends StatelessWidget {
  final int itemCount;
  final int currentIndex;
  final Function(int)? onDotTap;

  const _PageIndicator({
    required this.itemCount,
    required this.currentIndex,
    this.onDotTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(itemCount, (index) {
        final isActive = index == currentIndex;
        return GestureDetector(
          onTap: () => onDotTap?.call(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: isActive ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: isActive
                  ? AppColors.primary
                  : AppColors.border.withOpacity(0.5),
            ),
          ),
        );
      }),
    );
  }
}
