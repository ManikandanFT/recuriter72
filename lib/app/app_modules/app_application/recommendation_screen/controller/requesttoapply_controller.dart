import 'dart:convert';

import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../../../app_repositories/model/RecommendedUserModel.dart';

class RequesttoapplyController extends GetxController {
  final isLoading = false.obs;
  final isWorkExpanded = false.obs;

  late int jobPostId;
  late RecommendedUserModel user;

  @override
  void onInit() {
    final args = Get.arguments ?? {};
    jobPostId = args["job_post_id"];
    user = args["user"];

    print("Job ID received in request controller: $jobPostId");
    print("Job user received in request controller: ${user}");

    super.onInit();
  }


  // Future<void> requestApply() async {
  //   try {
  //     isLoading.value = true;
  //
  //     final body = {
  //       "job_post_id": jobPostId,
  //       "selected_user_ids": [user.userId]
  //     };
  //
  //     final response = await apiService.performPostRequest(
  //       endpoint: "/api/request-users-to-apply",
  //       requestBody: body,
  //       successFromJson: (json) => json,
  //       errorFromJson: (json) => json,
  //     );
  //
  //     if (response["status"] == "Success") {
  //       // show success snackbar (existing helper)
  //       CustomSnackBarWidget.showSuccess("Notifications sent successfully");
  //
  //       // let the user see the snackbar, then close returning true
  //       await Future.delayed(const Duration(milliseconds: 200));
  //
  //       Navigator.pop(Get.context!, true);
  //     } else {
  //       showStyledErrorSnackBar(response["message"] ?? "Something went wrong");
  //     }
  //   } catch (e) {
  //     showStyledErrorSnackBar("Failed: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }


  Future<void> requestApply() async {
    try {
      isLoading.value = true;

      final body = {
        "job_post_id": jobPostId,
        "selected_user_ids": [user.userId]
      };



      final response = await apiService.performPostRequest(
        endpoint: "/api/request-users-to-apply",
        requestBody: body,
        successFromJson: (json) => json,
        errorFromJson: (json) => json,
      );



      final status = response["status"]?.toString() ?? "";

      debugPrint("🔍 API RESPONSE: ${jsonEncode(response)}");

      // SUCCESS CASE — show API message
      if (status == "Success") {
        final successMessage = response["message"] ?? "Success";
        CustomSnackBarWidget.showSuccess(successMessage);

        await Future.delayed(const Duration(milliseconds: 200));
        Navigator.pop(Get.context!, true);
        return;
      }



      // // LIMIT REACHED CASE
      // if (status == "LIMIT_REACHED") {
      //
      //   showSimpleConfirmDialog(
      //     context: Get.context!,
      //     title: "Unlock AI Recommendations",
      //     boldMessage: "Your request limit has been reached.",
      //     lightMessage: response["message"]?? "Your request limit has been reached.",
      //     okText: AppStrings.viewPlans,
      //     cancelText: AppStrings.maybeLater,
      //     onOk: () {
      //       // Navigate to pricing
      //       // Get.toNamed(AppRoutes.pricingPlanScreen);
      //     },
      //   );
      //
      //   // showStyledErrorSnackBar(
      //   //     response["limit_message"] ??
      //   //         response["message"] ??
      //   //         "Your request limit has been reached."
      //   // );
      //
      //   return;
      // }

      // OTHER ERRORS
      showStyledErrorSnackBar(response["message"] ?? "Something went wrong");

    } catch (e) {
      showStyledErrorSnackBar("Failed: $e");
    } finally {
      isLoading.value = false;
    }
  }

}
