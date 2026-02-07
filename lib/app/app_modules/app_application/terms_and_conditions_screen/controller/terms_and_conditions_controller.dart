import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';



// class TermsAndConditionController extends GetxController {
//
//
//   Widget bulletText(String text) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             '• ', // bullet point symbol
//             style: TextStyle(
//               fontSize: 16,
//               height: 1.4,
//               color: Colors.grey
//             ),
//           ),
//           Expanded(
//             child: AppCustomTextWidget(
//               text: text,
//               fontSize: 16,
//               fontWeight: FontWeight.w400,
//               color: AppColors.text,
//               maxLines: null,
//               overflow: TextOverflow.visible,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


class TermsAndConditionsResponse {
  final String status;
  final int code;
  final String message;
  final List<TermsAndConditionsItem> data;

  TermsAndConditionsResponse({
    required this.status,
    required this.code,
    required this.message,
    required this.data,
  });

  bool get isSuccess => status.toLowerCase() == 'success' && code == 200;

  factory TermsAndConditionsResponse.fromJson(Map<String, dynamic> json) {
    return TermsAndConditionsResponse(
      status: json['status'] ?? '',
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => TermsAndConditionsItem.fromJson(item as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  factory TermsAndConditionsResponse.error(Map<String, dynamic> json) {
    return TermsAndConditionsResponse(
      status: json['status'] ?? 'error',
      code: json['code'] ?? 0,
      message: json['message'] ?? 'An error occurred',
      data: [],
    );
  }
}

class TermsAndConditionsItem {
  final int id;
  final String title;
  final String? description;
  final List<String> points;
  final String? content;
  final String? status;
  final String createdAt;
  final String updatedAt;

  TermsAndConditionsItem({
    required this.id,
    required this.title,
    this.description,
    required this.points,
    this.content,
    this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TermsAndConditionsItem.fromJson(Map<String, dynamic> json) {
    return TermsAndConditionsItem(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description']?.toString().isEmpty ?? true
          ? null
          : json['description'],
      points: (json['points'] as List<dynamic>?)
          ?.map((point) => point.toString())
          .where((point) => point.isNotEmpty) // Filter out empty strings
          .toList() ??
          [],
      content: json['content']?.toString().isEmpty ?? true
          ? null
          : json['content'],
      status: json['status'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'points': points,
      'content': content,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}



class TermsAndConditionController extends GetxController {
  var isLoading = true.obs;
  var hasError = false.obs;
  var errorMessage = ''.obs;
  var termsAndConditionsItems = <TermsAndConditionsItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTermsAndConditions();
  }

  Future<void> fetchTermsAndConditions() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      final response = await apiService.performGetRequest<TermsAndConditionsResponse>(
        endPoint: ApiConstants.recruiterTermsConditionsEndpoint,
        successFromJson: (json) => TermsAndConditionsResponse.fromJson(json),
        errorFromJson: (json) => TermsAndConditionsResponse.error(json),
      );

      if (response.isSuccess) {
        termsAndConditionsItems.value = response.data;
      } else {
        hasError.value = true;
        errorMessage.value = response.message;
      }
    } on NoInternetException {
      hasError.value = true;
      errorMessage.value = 'No internet connection';
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'An error occurred: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Widget bulletText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              fontSize: 16,
              height: 1.4,
              color: Colors.grey,
            ),
          ),
          Expanded(
            child: AppCustomTextWidget(
              text: text,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
              maxLines: null,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}