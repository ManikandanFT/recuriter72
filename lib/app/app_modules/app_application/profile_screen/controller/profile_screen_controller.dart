import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/log_out_response_model.dart';
import 'package:talent_force_recruiter/app/app_routes/app_routes/app_routes.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import 'package:talent_force_recruiter/app/app_repositories/local/sharedPreferences_helper.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/school_details_get_response_model.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/manage_subscription_plan_model.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/view/subscription_plans_view.dart';
import '../../../../app_utils/api_constants/api_constants.dart';



class ProfileScreenController extends GetxController {
  var profileImage = "".obs;
  var profileName = "".obs;
  var isLogoutLoading = false.obs;
  var isLoading = false.obs;

  var isSubscriptionActive = false.obs;
  var isSubscriptionExpanded = false.obs;

  // var showSubscriptionDetail = false.obs;


  // List to store fetched school details
  var schoolDetails = <SchoolDetailsGetData>[].obs;
  RxList<ManageSubscriptionPlan> plans = <ManageSubscriptionPlan>[].obs;
  RxString selectedPlan = "".obs;
  Rx<ManageSubscriptionPlan?> activePlan = Rx<ManageSubscriptionPlan?>(null);

  var isDeactivateLoading = false.obs;


  @override
  void onInit() {
    super.onInit();
    fetchSchoolDetails();
    fetchPlans();
  }

  // 📘 About section list
  List<String> aboutList = [
    AppStrings.aboutUs,
    AppStrings.privacyPolicy,
    AppStrings.termsAndCondition,
    AppStrings.refundandCancellationPolicy,
  ];

  // ✅ SUBSCRIPTION REMOVE FROM LIST - HANDLED SEPARATELY IN APP CUSTOM SUBSCRIPTION CARD WIDGET
  List<String> generalList = [
    AppStrings.notifications, // ✅ Index 0 - Notifications
    AppStrings.helpCenter,    // ✅ Index 1 - Help Center
    AppStrings.logout,        // ✅ Index 2 - Logout
  ];

  // 📍 About Tap Action
  void aboutTapAction({required int index}) {
    switch (index) {
      case 0:
        Get.toNamed(AppRoutes.aboutScreen);
        break;
      case 1:
        Get.toNamed(AppRoutes.privacyPolicyScreen);
        break;
      case 2:
        Get.toNamed(AppRoutes.termsAndConditionsScreen);
        break;
      case 3:
        Get.toNamed(AppRoutes.refundAndCancellationPolicyScreen);
        break;
      default:
        break;
    }
  }

  // 📍 General Tap Action - UPDATED (SUBSCRIPTION REMOVED)
  void generalTapAction({required int index}) {
    switch (index) {
      case 0: // ✅ Notifications
        Get.toNamed(AppRoutes.notificationScreen);
        break;
      case 1: // ✅ Help Center
        Get.toNamed(AppRoutes.helpCenterScreen);
        break;
      case 2: // ✅ Logout
        logoutDialog();
        break;
      default:
        break;
    }
  }

  // 📍 View Profile Tap
  void viewProfileTapAction() {
    Get.toNamed(AppRoutes.viewProfileScreen);
  }


  // //📍 Subscription Tap
  // void onSubscriptionTap() {
  //   Get.dialog(const SubscriptionDialog(), barrierDismissible: true);
  //  }

  // ✅ SUBSCRIPTION SEPARATE METHOD

 //  void onSubscriptionTap() {
 //
 //    Get.put(SubscriptionController());
 //    Get.dialog(const SubscriptionDialog());
 //   //  Get.toNamed(AppRoutes.subscriptionPlans);
 //    // Get.toNamed(AppRoutes.manageSubscriptionPlans);
 //
 //
 //
 //     // Get.toNamed(AppRoutes.subscriptionPlans);
 //   //   Get.toNamed(AppRoutes.manageSubscriptionPlans);
 //
 //   // Get.toNamed(AppRoutes.upgradeSubscription);
 //
 // }

  void onSubscriptionTap() {
    final plan = activePlan.value;

    // No plan at all
    if (plan == null) {
      Get.put(SubscriptionController());
      Get.dialog(
        const SubscriptionDialog(),
        barrierDismissible: true,
      );
      return;
    }

    final double price = plan.price; // ✅ DIRECT

    if (price <= 0) {
      // 🆓 FREE PLAN
      Get.put(SubscriptionController());
      Get.dialog(
        const SubscriptionDialog(),
        barrierDismissible: true,
      );
    } else {
      // 💳 PAID PLAN
      Get.toNamed(AppRoutes.manageSubscriptionPlans);
    }
  }




  // ✅ SUBSCRIPTION ACTIVATE
  void activateSubscription() {
    isSubscriptionActive.value = true;
    update();
    debugPrint("✅ Subscription activated!");
  }




  Future<void> deactivateAccountDialog() async {
    await showImageConfirmDialog(
      context: Get.context!,
      title: "Are you sure you want to \n deactivate the account?",
      message:
      "Do you really want to deactivate your account? You can reactivate it within 15 days by logging in again. After 15 days, your account and data will be permanently deleted",
      image: Image.asset(AppImages.logoutImage),
      isLoading: isDeactivateLoading.value,
      isFromLogout: false,
      primaryText: "Deactivate",
      secondaryText: AppStrings.cancel,
      onPrimary: () {
        deactivateAccountApi();
      },
      onSecondary: () {},
    );
  }



  Future<void> deactivateAccountApi() async {
    try {
      isDeactivateLoading.value = true;
      update();

      final result = await apiService.performPostRequest(
        endpoint: "/api/auth-recruiter-deactivate-account",
        requestBody: {},
        successFromJson: (json) => json,
        errorFromJson: (json) => json,
      );

      // ✅ MATCH YOUR RESPONSE
      if (result["status"] == "Success" && result["code"] == 200) {
        CustomSnackBarWidget.showSuccess(
          result["message"] ??
              "Account deactivation requested successfully",
        );

        // 🧹 Clear local storage
        await sharedPreferencesHelper.clearAll();
        await sharedPreferencesHelper.init();

        // 🚀 Redirect to login
        Get.offAllNamed(AppRoutes.loginScreen);
      } else {
        CustomSnackBarWidget.showError(
          result["message"] ?? "Failed to deactivate account",
        );
      }
    } catch (e) {
      debugPrint("❌ Deactivate Account Error: $e");
      CustomSnackBarWidget.showError("Something went wrong");
    } finally {
      isDeactivateLoading.value = false;
      update();
    }
  }



  // Fetch School Details API (GET)
  Future<void> fetchSchoolDetails() async {
    try {
      isLoading.value = true;
      update();

      final result = await apiService.performGetRequest(
        endPoint: ApiConstants.SchoolDetailsEndpoint,
        successFromJson: (data) => SchoolDetailsGetResponseModel.fromJson(data),
        errorFromJson: (data) => SchoolDetailsGetResponseModel.fromJson(data),
      );

      if (result.code == "Success" && result.data != null && result.data!.isNotEmpty) {
        schoolDetails.assignAll(result.data!);

        final firstSchool = result.data!.first;

        profileName.value = firstSchool.schoolName ?? "Unknown School";
        profileImage.value = firstSchool.schoolImage ?? "";


        // 👇👇 YOU WANT THIS PRINT
        debugPrint("🏫 School Name: ${firstSchool.schoolName}");
        debugPrint("📞 Phone: ${firstSchool.schoolPhoneNumber}");
        debugPrint("📧 Email: ${firstSchool.schoolEmail}");

        debugPrint("✅ Profile fetched successfully!");
      } else {
        debugPrint("⚠️ Profile fetch failed: ${result.message}");
      }
    } catch (e) {
      debugPrint("❌ Error fetching profile: $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  // 📍 Logout Confirmation Dialog
  Future<void> logoutDialog() async {
    await showImageConfirmDialog(
      context: Get.context!,
      title: AppStrings.areYouSureYouWantToLogOut,
      message: AppStrings.youWillBeLoggedOut,
      image: Image.asset(AppImages.logoutImage),
      isLoading: isLogoutLoading.value,
      isFromLogout: true,
      onPrimary: () {
        logOutApi();
      },
      secondaryText: AppStrings.cancel,
      onSecondary: () {},
    );
  }

  // LOGOUT API (POST)
  Future<void> logOutApi() async {
    debugPrint("🚀 Logout API triggered");

    try {
      isLogoutLoading.value = true;
      update();

      final deviceInfoPlugin = DeviceInfoPlugin();
      String deviceInfo = "Unknown";

      if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        // deviceInfo = "${androidInfo.brand}_${androidInfo.version.release}";
        deviceInfo = "${androidInfo.id}";
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        // deviceInfo = "${iosInfo.utsname.machine}_${iosInfo.systemVersion}";
        deviceInfo = "${iosInfo.identifierForVendor}";
      }

      debugPrint("📱 Device Info: $deviceInfo");

      final result = await apiService.performPostRequest(
        endpoint: ApiConstants.logOutEndpoint,
        requestBody: {"device_info": deviceInfo},
        successFromJson: (data) => LogOutResponseModel.fromJson(data),
        errorFromJson: (data) => LogOutResponseModel.fromJson(data),
      );

      if (result.code == "Success"|| result.code == 200 ) {
        debugPrint("✅ Logout successful: ${result.message}");
        CustomSnackBarWidget.showSuccess(result.message ?? "Logout successful!");
      }
      else if (result.code == "Error" &&
          (result.message?.contains("Session expired") ?? false)) {
        debugPrint("⚠️ Token expired or already logged out — handling gracefully");
      }
      else {
        debugPrint("❌ Logout failed: ${result.message}");
        CustomSnackBarWidget.showError(result.message ?? "Logout failed");
      }

    } catch (e) {
      debugPrint("💥 Error in logout: $e");
      CustomSnackBarWidget.showError("Error: $e");
    } finally {
      await sharedPreferencesHelper.clearAll();
      await sharedPreferencesHelper.init();

      final token = await sharedPreferencesHelper.getAccessToken();
      debugPrint("🧽 After clearAll(): token = $token");

      Get.offAllNamed(AppRoutes.loginScreen);

      isLogoutLoading.value = false;
      update();
    }
  }



  /// TO GET THE SUBSCRIPTION DETAILS IN CARD
  Future<void> fetchPlans() async {
    try {
      isLoading.value = true;


      final response = await apiService.performGetRequest(
       // endPoint: "/api/recruiter-subscription-details",
        endPoint: ApiConstants.subscriptionDetails,
        successFromJson: (json) {
          final data = json["data"];
          return [ManageSubscriptionPlan.fromJson(data)];
        },
        errorFromJson: (json) {
          return <ManageSubscriptionPlan>[];
        },
      );

      plans.value = List<ManageSubscriptionPlan>.from(response);

      // 🔥 Find active plan
      final foundActivePlan = plans.firstWhereOrNull(
            (p) => p.statusBadge.toLowerCase() == "active",
      );

      // final foundActivePlan = plans.firstWhereOrNull(
      //       (p) => p.statusBadge.toLowerCase() == "active",
      // );


      // 🔥 Assign to controller variable
      activePlan.value = foundActivePlan;


// 🔥 TEMPORARY OVERRIDE FOR TESTING EXPIRY

//       if (activePlan.value != null) {
//         activePlan.value = ManageSubscriptionPlan(
//           id: activePlan.value!.id,
//           name: activePlan.value!.name,
//           price: activePlan.value!.price,
//           timespan: activePlan.value!.timespan,
//           statusBadge: activePlan.value!.statusBadge,
//           content: activePlan.value!.content,
//           startDate: activePlan.value!.startDate,
//           expiresOn: "Jan 30, 2025",   //  Force expired date
//           createdAt: activePlan.value!.createdAt,
//           updatedAt: activePlan.value!.updatedAt,
//         );
//       }



      // 🔥 Update subscription active flag
      if (foundActivePlan != null) {
        selectedPlan.value = foundActivePlan.name;
        isSubscriptionActive.value = true;
      } else {
        isSubscriptionActive.value = false;
        if (plans.isNotEmpty) {
          selectedPlan.value = plans.first.name;
        }
      }


      print("🔥 ACTIVE PLAN: ${activePlan.value?.name}");
      print("🔥 SUBSCRIPTION ACTIVE: ${isSubscriptionActive.value}");

    } catch (e) {
      print("❌ fetchPlans ERROR: $e");
    } finally {
      isLoading.value = false;
    }
  }
  bool get isPlanExpired {
    final plan = activePlan.value;
    if (plan == null || plan.expiresOn == null) return false;


    try {
      // Convert format: "May 20, 2026" → DateTime
      final parsedDate = DateFormat("MMM d, yyyy").parse(plan.expiresOn!);
      return parsedDate.isBefore(DateTime.now());
    } catch (_) {
      return false;
    }
  }




//
  // Future<void> fetchPlans() async {
  //   try {
  //     isLoading.value = true;
  //
  //     final response = await apiService.performGetRequest(
  //       endPoint: "/api/recruiter-subscription-details",
  //       successFromJson: (json) {
  //         final data = json["data"];
  //         return [ManageSubscriptionPlan.fromJson(data)];
  //       },
  //       errorFromJson: (json) {
  //         return <ManageSubscriptionPlan>[];
  //       },
  //     );
  //
  //     plans.value = List<ManageSubscriptionPlan>.from(response);
  //
  //     // 🔥 Identify active plan safely
  //     final activePlan = plans.firstWhereOrNull(
  //           (p) => p.statusBadge.toLowerCase() == "active",
  //     );
  //
  //     if (activePlan != null) {
  //       selectedPlan.value = activePlan.name;
  //       isSubscriptionActive.value = true;        // <---- ADD THIS
  //     } else {
  //       isSubscriptionActive.value = false;       // <---- ADD THIS
  //       if (plans.isNotEmpty) {
  //         selectedPlan.value = plans.first.name;  // fallback
  //       }
  //     }
  //
  //     print("SUBSCRIPTION ACTIVE = ${isSubscriptionActive.value}");
  //
  //   } catch (e) {
  //     print("❌ fetchPlans ERROR: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

}