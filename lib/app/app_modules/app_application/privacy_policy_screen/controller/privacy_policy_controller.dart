import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/privacy_policy_model.dart';
import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyController extends GetxController {
  var isLoading = true.obs;
  var hasError = false.obs;
  var errorMessage = ''.obs;
  var privacyPolicyItems = <PrivacyPolicyItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchPrivacyPolicy();
  }

  Future<void> fetchPrivacyPolicy() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      final response = await apiService.performGetRequest<PrivacyPolicyResponse>(
        endPoint: ApiConstants.recruiterPrivacyPolicyEndpoint,
        successFromJson: (json) => PrivacyPolicyResponse.fromJson(json),
        errorFromJson: (json) => PrivacyPolicyResponse.error(json),
      );

      if (response.isSuccess) {
        privacyPolicyItems.value = response.data;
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
