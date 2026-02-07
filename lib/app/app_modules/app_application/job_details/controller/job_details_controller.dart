import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_routes/app_routes/app_routes.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';

class JobDetailController extends GetxController {

  // var jobData = {}.obs;
  var jobData = <String, dynamic>{}.obs;

  final apiService = ApiService.apiService;



  @override
  void onInit() {
    super.onInit();
    jobData.clear();

    print("✅ JobDetailController INIT");

    // jobData.value = Get.arguments ?? {};
    // if (Get.arguments != null) {
    //   jobData.value = Map<String, dynamic>.from(Get.arguments);
    // }

    final args = Get.arguments;
    if (args != null) {
      if (args is Map && args.containsKey('jobId')) {
        final jobId = args['jobId'];
        fetchJobDetails(jobId);
      } else if (args is Map && args.containsKey('jobData')) {
        // If already have jobData (fallback)
        jobData.value = Map<String, dynamic>.from(args['jobData']);
      } else {
        print("⚠️ No valid jobId or jobData found in arguments");
      }
    }
  }


  Future<void> fetchJobDetails(int jobId) async {
    try {
      print("📡 Fetching Job Details for ID: $jobId");

      final response = await apiService.performGetRequest(
        endPoint: "/api/recruiter-jobs-full-details/$jobId",
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      print("📥 Job Details API Response: $response");

      if (response["status"] == "Success") {
        jobData.value = Map<String, dynamic>.from(response["data"]);
      } else {
        print("❌ Failed to fetch job details: ${response["message"]}");
      }
    } catch (e) {
      print("⚠️ Error while fetching job details: $e");
    }
  }



  void closePost() async {
    try {
      final jobId = jobData['job_post_id'];
      if (jobId == null) {
        print("⚠️ Job ID not found in jobData");
        return;
      }

      print("📡 Closing job post with ID: $jobId");

      final response = await apiService.performPostRequest(
        endpoint: "/api/close-jobs",
        requestBody: {"job_post_id": jobId},
        successFromJson: (json) => json,
        errorFromJson: (json) => json,
      );

      if (response["status"] == "Success") {
        print("✅ Job closed successfully");

        // 🔹 Navigate back to dashboard (Closed tab)
        Get.offAllNamed(
          AppRoutes.dashBoardScreen,
          arguments: {'selectedTab': 2, 'postInnerTab': 2},
        );
      } else {
        print("❌ Failed to close job: ${response["message"]}");
        showStyledErrorSnackBar(response["message"] ?? "Failed to close job");
      }
    } catch (e) {
      print("⚠️ Error while closing job: $e");
      showStyledErrorSnackBar("Something went wrong while closing job");
    }
  }


  // void closePost() {
  //
  //   Get.offAllNamed(
  //     AppRoutes.dashBoardScreen,
  //     arguments: {'selectedTab': 2, 'postInnerTab': 2}, // 0 = active post
  //   );
  //
  // }




  // void repostJob() {
  //   Get.toNamed(
  //     AppRoutes.repostJob,
  //     arguments: {
  //       'jobData': jobData.value,
  //       'source': 'expired' // or 'closed' based on where it came from
  //     },
  //   );
  // }

  void repostJob() async {
    try {
      final jobId = jobData['job_post_id'];
      if (jobId == null) {
        showStyledErrorSnackBar("Job ID not found");
        return;
      }

      // ✅ Navigate to RepostJobScreen and pass jobId
      Get.toNamed(
        AppRoutes.repostJob,
        arguments: {
          'jobId': jobId,
          'source': 'closed',
        },
      );
    } catch (e) {
      showStyledErrorSnackBar("Something went wrong while navigating to repost");
    }
  }


  void navigateBackToPosts() {
    Get.offAllNamed(
      AppRoutes.postsScreen,
      arguments: {'selectedTab': 2}, // 0 → Active tab
    );
  }


}