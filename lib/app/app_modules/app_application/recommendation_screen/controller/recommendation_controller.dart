// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import '../../../../app_repositories/model/RecommendedUserModel.dart';
// import '../../../../app_repositories/model/applicant_model.dart';
// import '../../../../app_repositories/network/api_service/api_service.dart';
// import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
//
//
//
// class RecommendationController extends GetxController {
//   RxBool isLoading = false.obs;
//   RxList<RecommendedUserModel> recommendedUsers = <RecommendedUserModel>[].obs;
//   RxInt displayLimit = 10.obs; // Initially show 10
//   int jobId = 0;
//
//   String planName = "Pro"; // default
//
//   RxBool isLoadingMore = false.obs;
//   RxInt offset = 0.obs;
//   final int limit = 10;
//   RxBool hasMoreData = true.obs;
//
//   late ScrollController scrollController;
//
//
//
//   @override
//   void onInit() {
//     final args = Get.arguments;
//     jobId = args['jobId'] ?? 0;
//     fetchRecommendedUsers(jobId);
//
//
//     scrollController = ScrollController();
//     scrollController.addListener(_onScroll);
//
//     super.onInit();
//   }
//
//   @override
//   void onClose() {
//     scrollController.dispose();
//     super.onClose();
//   }
//
//   void _onScroll() {
//     if (planName != "Enterprise") return;
//
//     if (scrollController.position.pixels >=
//         scrollController.position.maxScrollExtent - 100 &&
//         !isLoadingMore.value &&
//         hasMoreData.value) {
//       fetchRecommendedUsers(jobId, isPagination: true);
//     }
//   }
//
//   void showAllUsers() {
//     displayLimit.value = recommendedUsers.length;
//   }
//
//
//   Future<void> fetchRecommendedUsers(
//       int jobPostId, {
//         bool isPagination = false,
//       }) async {
//     try {
//       if (isPagination) {
//         isLoadingMore.value = true;
//       } else {
//         isLoading.value = true;
//         offset.value = 0;
//         hasMoreData.value = true;
//         recommendedUsers.clear();
//       }
//
//       final response = await apiService.performGetRequest(
//         endPoint:
//         "/api/ai-recommendation-users-details/$jobPostId?limit=$limit&offset=${offset.value}",
//         successFromJson: (json) {
//           planName = json["plan_name"];
//
//           List<dynamic> list = json["top_recommended_users"] ?? [];
//           return list
//               .map((item) => RecommendedUserModel.fromJson(item))
//               .toList();
//         },
//         errorFromJson: (_) => <RecommendedUserModel>[],
//       );
//
//       if (response.isEmpty) {
//         hasMoreData.value = false;
//       } else {
//         recommendedUsers.addAll(response);
//         offset.value += limit;
//       }
//     } catch (e) {
//       showStyledErrorSnackBar("Failed: $e");
//     } finally {
//       isLoading.value = false;
//       isLoadingMore.value = false;
//     }
//   }
//
//   // Future<void> fetchRecommendedUsers(int jobPostId) async {
//   //   try {
//   //     isLoading.value = true;
//   //     final response = await apiService.performGetRequest(
//   //       endPoint: "/api/ai-recommendation-users-details/$jobPostId",
//   //       successFromJson: (json) {
//   //
//   //         planName = json["plan_name"];
//   //         List<dynamic> list = json["top_recommended_users"] ?? [];
//   //         return list.map((item) => RecommendedUserModel.fromJson(item)).toList();
//   //       },
//   //       errorFromJson: (_) => <RecommendedUserModel>[],
//   //     );
//   //     recommendedUsers.assignAll(response);
//   //   } catch (e) {
//   //     showStyledErrorSnackBar("Failed: $e");
//   //   } finally {
//   //     isLoading.value = false;
//   //   }
//   // }
//
//   void updateRequestStatus(int index, bool status) {
//     final old = recommendedUsers[index];
//     recommendedUsers[index] = RecommendedUserModel(
//       userId: old.userId,
//       name: old.name,
//       email: old.email,
//       phone: old.phone,
//       profileImg: old.profileImg,
//       resume: old.resume,
//       country: old.country,
//       state: old.state,
//       city: old.city,
//       area: old.area,
//       pincode: old.pincode,
//       summary: old.summary,
//       workExperience: old.workExperience,
//       education: old.education,
//       teachingExperience: old.teachingExperience,
//       currentSalary: old.currentSalary,
//       expectedSalary: old.expectedSalary,
//       languagesProficiency: old.languagesProficiency,
//       demoVideos: old.demoVideos,
//       jobSeekingStatus: old.jobSeekingStatus,
//       aiScore: old.aiScore,
//       requested: status,
//     );
//     recommendedUsers.refresh();
//   }
// }



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../../../app_repositories/model/RecommendedUserModel.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';

class RecommendationController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;

  RxList<RecommendedUserModel> recommendedUsers =
      <RecommendedUserModel>[].obs;

  RxInt offset = 0.obs;
  final int limit = 10;
  RxBool hasMoreData = true.obs;

  int jobId = 0;

  /// 🔑 Backend driven
  RxInt planId = 0.obs;
  RxnInt aiLimit = RxnInt(); // null => unlimited

  late ScrollController scrollController;

  final adminPlanController =
  Get.find<adminSubscriptionPlansController>();

  @override
  void onInit() {
    final args = Get.arguments;
    jobId = args['jobId'] ?? 0;

    scrollController = ScrollController();
    scrollController.addListener(_onScroll);

    fetchRecommendedUsers(jobId);
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void _onScroll() {
    /// 🔥 Only unlimited plans paginate
    if (aiLimit.value != null) return;

    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 100 &&
        !isLoadingMore.value &&
        hasMoreData.value) {
      fetchRecommendedUsers(jobId, isPagination: true);
    }
  }

  Future<void> fetchRecommendedUsers(
      int jobPostId, {
        bool isPagination = false,
      }) async {
    try {
      if (isPagination) {
        isLoadingMore.value = true;
      } else {
        isLoading.value = true;
        offset.value = 0;
        hasMoreData.value = true;
        recommendedUsers.clear();
      }

      final response = await apiService.performGetRequest(
        endPoint:
        "/api/ai-recommendation-users-details/$jobPostId?limit=$limit&offset=${offset.value}",
        successFromJson: (json) {
          /// 🔑 Backend plan id
          planId.value = json["plan_id"];

          /// 🔑 Admin plan mapping
          final adminPlan =
          adminPlanController.getPlanById(planId.value);
          aiLimit.value = adminPlan?.limits.aiLimit;

          List list = json["top_recommended_users"] ?? [];
          return list
              .map((e) => RecommendedUserModel.fromJson(e))
              .toList();
        },
        errorFromJson: (_) => <RecommendedUserModel>[],
      );

      if (response.isEmpty) {
        hasMoreData.value = false;
      } else {
        recommendedUsers.addAll(response);
        offset.value += limit;
      }
    } catch (e) {
      showStyledErrorSnackBar("Failed: $e");
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  void updateRequestStatus(int index, bool status) {
    final old = recommendedUsers[index];
    recommendedUsers[index] = RecommendedUserModel(
      userId: old.userId,
      name: old.name,
      email: old.email,
      phone: old.phone,
      profileImg: old.profileImg,
      resume: old.resume,
      country: old.country,
      state: old.state,
      city: old.city,
      area: old.area,
      pincode: old.pincode,
      summary: old.summary,
      isFresher: old.isFresher,
      workExperience: old.workExperience,
      education: old.education,
      teachingExperience: old.teachingExperience,
      currentSalary: old.currentSalary,
      expectedSalary: old.expectedSalary,
      languagesProficiency: old.languagesProficiency,
      demoVideos: old.demoVideos,
      jobSeekingStatus: old.jobSeekingStatus,
      aiScore: old.aiScore,
      requested: status,
    );
    recommendedUsers.refresh();
  }

}
