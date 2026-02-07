/// Response model for recruiter banners API
/// API: /api/recruiter-banners
class BannerResponse {
  final String status;
  final int code;
  final String message;
  final List<BannerItem> banners;

  BannerResponse({
    required this.status,
    required this.code,
    required this.message,
    required this.banners,
  });

  factory BannerResponse.fromJson(Map<String, dynamic> json) {
    return BannerResponse(
      status: json['status'] ?? '',
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      banners: json['data'] != null
          ? (json['data'] as List)
              .map((e) => BannerItem.fromJson(e))
              .toList()
          : [],
    );
  }

  factory BannerResponse.error(Map<String, dynamic> json) {
    return BannerResponse(
      status: 'Error',
      code: json['code'] ?? 0,
      message: json['message'] ?? 'Something went wrong',
      banners: [],
    );
  }
}

/// Individual banner item model
class BannerItem {
  final int id;
  final String bannerImage;

  BannerItem({
    required this.id,
    required this.bannerImage,
  });

  factory BannerItem.fromJson(Map<String, dynamic> json) {
    return BannerItem(
      id: json['id'] ?? 0,
      bannerImage: json['banner_image'] ?? '',
    );
  }
}
