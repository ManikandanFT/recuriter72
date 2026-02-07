import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../app_repositories/model/job_category_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_routes/app_routes/app_routes.dart';
import '../../../../app_utils/api_constants/api_constants.dart';
import '../../../../app_widgets/app_custom_alertBox_widget/app_custom_alertBox_widget.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_widgets/app_custom_premiumPlan_dailog_widget/app_custom_premiumPlan_widget.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';
import '../../admin_subscription_plan/admin_subscription_plan_model.dart';
import '../../subscription/subscription_plans/controller/subscription_plans_controller.dart';

class RepostJobController extends GetxController {
  final jobRoleController = TextEditingController();
  final minExpController = TextEditingController();
  final maxExpController = TextEditingController();
  final qualificationController = TextEditingController();
  final minSalaryController = TextEditingController();
  final maxSalaryController = TextEditingController();
  final pincodeController = TextEditingController();



  final jobRoleFocus = FocusNode();
  final minExpFocus = FocusNode();
  final maxExpFocus = FocusNode();
  final qualificationFocus = FocusNode();
  final minSalaryFocus = FocusNode();
  final maxSalaryFocus = FocusNode();
  final pincodeFocus = FocusNode();
  final endDateFocus = FocusNode();


  List<String> subjectList = [];
  List<String> workTypeList = [];
  List<String> levelList = [];
  List<String> qualificationList = [];


  String? selectedSubject;
  String? selectedWorkType;
  String? selectedLevel;
  String? selectedQualification;


  var subjectErrorMsg = "".obs;
  var jobRoleErrorMsg = "".obs;
  var workTypeErrorMsg = "".obs;
  var expErrorMsg = "".obs;
  var levelErrorMsg = "".obs;
  var qualificationErrorMsg = "".obs;
  var salaryErrorMsg = "".obs;
  var pincodeErrorMsg = "".obs;
  var endDateErrorMsg = "".obs;

  String buttonType = 'post';

  RxBool isReposting = false.obs;

  RxBool isInitialLoading = true.obs;



  String get cleanMinSalary {
    return minSalaryController.text
        .replaceAll(RegExp(r'[^0-9]'), ''); // Remove ₹, commas, spaces
  }

  String get cleanMaxSalary {
    return maxSalaryController.text
        .replaceAll(RegExp(r'[^0-9]'), '');
  }



  Future<void> fetchSubjects() async {
    try {
      final result = await apiService.performGetRequest(
        endPoint: ApiConstants.subjectdropdownEndpoint,
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      if (result['status'] == 'Success' && result['result'] != null) {
        final List<dynamic> results = result['result'];
        subjectList = results
            .map((e) => JobCategoryModel.fromJson(e).categoryName)
            .toList();
      } else {
        subjectList = [];
      }

      update();
    } catch (e) {
      debugPrint("⚠️ Failed to load subjects: $e");
      subjectList = [];
      update();
    }
  }


  Future<void> fetchWorkType() async {
    try {
      final result = await apiService.performGetRequest(
        endPoint: ApiConstants.workTypedropdownEndpoint,
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      if (result['status'] == 'Success' && result['data'] != null) {
        final List<dynamic> results = result['data'];
        workTypeList = results.map((e) => e['job_type'].toString()).toList();
      } else {
        workTypeList = [];
      }

      update();
    } catch (e) {
      debugPrint("⚠️ Failed to load work type: $e");
      workTypeList = [];
      update();
    }
  }


  Future<void> fetchCompartmentLevels() async {
    try {
      final result = await apiService.performGetRequest(
        endPoint: ApiConstants.compartmentLevelsdropdownEndpoint,
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      if (result['status'] == 'Success' && result['data'] != null) {
        final List<dynamic> results = result['data'];
        levelList =
            results.map((e) => e['compartment_level'].toString()).toList();
      } else {
        levelList = [];
      }

      update();
    } catch (e) {
      debugPrint("⚠️ Failed to load compartment levels: $e");
      levelList = [];
      update();
    }
  }


  Future<void> fetchEducationQualification() async {
    try {
      final result = await apiService.performGetRequest(
        endPoint:ApiConstants.educationQualificationLevelsdropdownEndpoint,
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      if (result['status'] == 'Success' && result['data'] != null) {
        final List<dynamic> results = result['data'];
        qualificationList = results
            .map((e) => e['education_qualification_list'].toString())
            .toList();
      } else {
        qualificationList = [];
      }

      update();
    } catch (e) {
      debugPrint("⚠️ Failed to load qualifications: $e");
      qualificationList = [];
      update();
    }
  }


  void updateDropdown(String field, String? value) {
    switch (field) {
      case "subject":
        selectedSubject = value;
        break;
      case "workType":
        selectedWorkType = value;
        break;
      case "level":
        selectedLevel = value;
        break;
      case "qualification":
        selectedQualification = value;
        break;
    }
    update();
  }


  bool validatePostJobForm() {
    bool isValid = true;
    jobRoleErrorMsg.value = "";
    subjectErrorMsg.value = "";
    workTypeErrorMsg.value = "";
    expErrorMsg.value = "";
    levelErrorMsg.value = "";
    qualificationErrorMsg.value = "";
    salaryErrorMsg.value = "";
    pincodeErrorMsg.value = "";
    endDateErrorMsg.value = "";

    if (jobRoleController.text.isEmpty) {
      jobRoleErrorMsg.value = AppStrings.pleaseEnterJobRole;
      isValid = false;
    }

    if (selectedSubject == null) {
      subjectErrorMsg.value = AppStrings.pleaseSelectSubject;
      isValid = false;
    }

    if (selectedWorkType == null) {
      workTypeErrorMsg.value = AppStrings.pleaseSelectWorkType;
      isValid = false;
    }

    if (minExpController.text.isEmpty || maxExpController.text.isEmpty) {
      expErrorMsg.value = AppStrings.pleaseEnterExperience;
      isValid = false;
    }

    if (selectedLevel == null) {
      levelErrorMsg.value = AppStrings.pleaseSelectLevel;
      isValid = false;
    }

    if (selectedQualification == null) {
      qualificationErrorMsg.value = AppStrings.pleaseEnterQualification;
      isValid = false;
    }

    if (minSalaryController.text.isEmpty || maxSalaryController.text.isEmpty) {
      salaryErrorMsg.value = AppStrings.pleaseEnterSalary;
      isValid = false;
    }

    if (pincodeController.text.isEmpty) {
      pincodeErrorMsg.value = AppStrings.pleaseEnterPincode;
      isValid = false;
    } else if (!appValidations.validatePinCode(pinCode: pincodeController.text)) {
      pincodeErrorMsg.value = AppStrings.pleaseEnterValidPincode;
      isValid = false;
    }

    // if (endDateController.text.isEmpty) {
    //   endDateErrorMsg.value = AppStrings.pleaseenterenddate;
    //   isValid = false;
    // }

    update();

    debugPrint('🧩 Validation Check — Current Values:');
    debugPrint('jobRole: ${jobRoleController.text}');
    debugPrint('subject: $selectedSubject');
    debugPrint('workType: $selectedWorkType');
    debugPrint('minExp: ${minExpController.text}');
    debugPrint('maxExp: ${maxExpController.text}');
    debugPrint('level: $selectedLevel');
    debugPrint('qualification: $selectedQualification');
    debugPrint('minSalary: ${minSalaryController.text}');
    debugPrint('maxSalary: ${maxSalaryController.text}');
    debugPrint('pincode: ${pincodeController.text}');

    return isValid;


  }

  void submitRepostJob(BuildContext context, int jobPostId) async {
    if (validatePostJobForm()) {
      try {

        isReposting.value = true;

        final requestBody = {
          "job_post_id": jobPostId,
          "job_role": jobRoleController.text.trim(),
          "subject": selectedSubject ?? "",
          "work_type": selectedWorkType ?? "",
          "experience_min": int.parse(minExpController.text.trim()),
          "experience_max": int.parse(maxExpController.text.trim()),
          "compartment_level": selectedLevel ?? "",
          "education_qualification": selectedQualification ?? "",
          "expected_salary_min": int.tryParse(cleanMinSalary) ?? 0,
          "expected_salary_max": int.tryParse(cleanMaxSalary) ?? 0,
          "pincode": pincodeController.text.trim(),
        };

        // 🟩 Debug — show what we are sending to the API
        debugPrint("============================================");
        debugPrint("📤 REPOST JOB API REQUEST BODY:");
        requestBody.forEach((key, value) {
          debugPrint("➡️ $key: $value");
        });
        debugPrint("============================================");
        debugPrint("========= EXPERIENCE DEBUG (REQUEST) =========");
        debugPrint("MIN EXP TEXTFIELD 👉 ${minExpController.text}");
        debugPrint("MAX EXP TEXTFIELD 👉 ${maxExpController.text}");
        debugPrint("MIN EXP SENT (int) 👉 ${requestBody['experience_min']}");
        debugPrint("MAX EXP SENT (int) 👉 ${requestBody['experience_max']}");
        debugPrint("==============================================");


        final result = await apiService.performPostRequest(
          endpoint: ApiConstants.repostJobEndpoint,
          requestBody: requestBody,
          successFromJson: (data) => data,
          errorFromJson: (data) => data,
        );

        // 🟦 Debug — show full response
        debugPrint("♻️ REPOST JOB API RESPONSE: $result");
        debugPrint("============================================");
        if (result["status"] == "Success") {
          final data = result["data"];
          final repostedJobId = data["job_post_id"];
          final endDate = data["end_date"];

          debugPrint("✅ Job Reposted Successfully!");
          debugPrint("🆔 New Job ID: $repostedJobId");
          debugPrint("📅 New End Date: $endDate");
          debugPrint("============================================");

          // Navigate to repost job detail screen with new job ID
          AppCustomAlertBox.show(
            context: context,
            title: AppStrings.congratulations,
            message:AppStrings.jobrepostsuccessfully,
            buttonText: "OK",
            showButton: true,
            onButtonPressed: () {
              Get.back(); // Close alert
              // Navigate to your repost job detail screen
              debugPrint("🆔 New send Job ID jobDetailrepost : $repostedJobId");

              // Get.delete<JobDetailController>();
              // Get.put(JobDetailController());
            //  Get.offNamed(
               // AppRoutes.jobDetailrepost,
               // arguments: {'jobId': repostedJobId},
              // if (Get.isRegistered<HomeScreenController>()) {
              // Get.delete<HomeScreenController>(force: true); // dispose it completely
              // }

              Get.offAllNamed(
                AppRoutes.dashBoardScreen,
                arguments: {'selectedTab':2}, // 0 → Active tab
              );


            },
          );
        }

        else  {

          final int? planId = result["plan_id"];

          if (planId == null) {
            debugPrint("🆔 Subscription plan id missing: $planId");
            return;
          }

          final adminPlanCtrl =
          Get.find<adminSubscriptionPlansController>();

          final AdminSubscriptionPlan? plan =
          adminPlanCtrl.getPlanById(planId);

          if (plan == null) {
            debugPrint("🆔 Subscription plan not configured by admin: $plan");
            return;
          }

          /// 🔹 Unlimited plan safety
          if (plan.isUnlimited) {

            debugPrint("🆔 Unlimited plan reached limit – backend issue ");
            return;
          }

          final int allowedPosts =
              plan.limits.jobPostsPerMonth ?? 0;

          showSimpleConfirmDialog(
            context: Get.context!,
            title: "Post Limit Reached",
            icon: Image.asset(
              "assets/images/stop_image.jpeg",
              height: 24,
              width: 24,
            ),
            boldMessage: "You're currently on ${plan.name} Plan",
            lightMessage:
            "This plan allows only $allowedPosts job posts per month.\n\n"
                "Upgrade to unlock unlimited jobs and more benefits.",
            okText: AppStrings.viewPlans,
            cancelText: AppStrings.maybeLater,
            onOk: () {
              // Get.toNamed(AppRoutes.pricingPlanScreen);
            },
          );
        }

        // else {
        //   debugPrint("❌ Repost failed — status: ${result["status"]}");
        //   debugPrint("🧾 Message: ${result["message"]}");
        //   debugPrint("============================================");
        //
        //   final planName = result["plan_name"];
        //
        //   debugPrint("❌ plan name this bro : ${result["plan_name"]}");
        //
        //
        //   if (planName == null) {
        //     showSimpleConfirmDialog(
        //       context: Get.context!,
        //       title: "Post Limit Reached",
        //       icon: Image.asset(
        //           "assets/images/stop_image.jpeg", height: 24, width: 24),
        //       boldMessage:
        //       "You’re currently on the Free Plan",
        //       lightMessage:
        //       "which allows only 1 job post per month. Upgrade to a Premium Plan to post unlimited jobs and unlock additional benefits.",
        //       okText: AppStrings.viewPlans,
        //       cancelText: AppStrings.maybeLater,
        //       onOk: () {
        //         // Navigate to pricing
        //         // Get.toNamed(AppRoutes.pricingPlanScreen);
        //       },
        //     );
        //   }
        //
        //   else if (planName == "Pro") {
        //
        //     final sc = Get.put(SubscriptionController());
        //     // 🔹 PRO PLAN REPOST LIMIT
        //     showSimpleConfirmDialog(
        //       context: Get.context!,
        //       title: "Post Limit Reached",
        //       icon: Image.asset(
        //           "assets/images/stop_image.jpeg", height: 24, width: 24),
        //       boldMessage:
        //       "You're currently on Pro Plan",
        //       lightMessage:
        //       "which allows only 5 job post per month. Upgrade to Enterprise Plan to unlock unlimited jobs and unlock additional benefits.",
        //       okText: AppStrings.viewPlans,
        //       cancelText: AppStrings.maybeLater,
        //       onOk: () {
        //         // Navigate to pricing
        //         // Get.toNamed(AppRoutes.pricingPlanScreen);
        //       },
        //     );
        //   }
        //
        //   else {
        //     // 🔹 GENERIC LIMIT/ERROR (Enterprise or Unknown)
        //     showStyledErrorSnackBar("Failed to repost job: ${result['message']}");
        //   }
        // }
      } catch (e) {
        showStyledErrorSnackBar("Failed to repost job: $e");
      } finally {
        isReposting.value = false;  // STOP LOADING
      }
    }
  }


  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }

  Future<void> _initializeData() async {
    try {

      isInitialLoading.value = true;
      // 🔹 Load all dropdown data first
      await Future.wait([
        fetchSubjects(),
        fetchWorkType(),
        fetchCompartmentLevels(),
        fetchEducationQualification(),
      ]);

      // 🔹 Then load job details (only after lists are ready)
      final args = Get.arguments;
      if (args != null && args['jobId'] != null) {
        final jobId = args['jobId'];
        await loadJobDetailsForEdit(jobId);
      } else {

      }

      update();
    } catch (e) {
      debugPrint("⚠️ Initialization error: $e");
    } finally {
      isInitialLoading.value = false; // 🟢 STOP LOADER
    }
  }

  Future<void> loadJobDetailsForEdit(int jobId) async {
    try {
      final result = await apiService.performGetRequest(
        endPoint: "${ApiConstants.recruiterJobPostByIdEndpoint}/$jobId",
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      if (result["status"] == "Success" && result["data"] != null) {
        final data = result["data"];

        jobRoleController.text = data["job_role"] ?? "";
        selectedSubject = data["subject"];
        selectedWorkType = data["work_type"];
        minExpController.text = data["experience_min"]?.toString() ?? "";
        maxExpController.text = data["experience_max"]?.toString() ?? "";
        selectedLevel = data["compartment_level"];
        selectedQualification = data["education_qualification"];

        // Convert salary values to ₹ format
        minSalaryController.text = "₹ ${NumberFormat('#,##,###').format(data["expected_salary_min"] ?? 0)}";
        maxSalaryController.text = "₹ ${NumberFormat('#,##,###').format(data["expected_salary_max"] ?? 0)}";

        pincodeController.text = data["address"]?["pincode"] ?? "";

        // selectedLevel = levelList.contains(data["compartment_level"]?.trim())
        //     ? data["compartment_level"]?.trim()
        //     : null;
        //
        //
        // selectedQualification = qualificationList.contains(data["education_qualification"]?.trim())
        //     ? data["education_qualification"]?.trim()
        //     : null;

        debugPrint("📘 Level List: ${levelList.join(", ")}");
        debugPrint("🎓 Qualification List: ${qualificationList.join(", ")}");
        debugPrint("🎯 API Level: ${data["compartment_level"]}");
        debugPrint("🎯 API Qualification: ${data["education_qualification"]}");
        update();
        debugPrint("✅ Job details loaded for edit: $data");
      } else {
        showStyledErrorSnackBar("Failed to load job details");
      }
    } catch (e) {
      debugPrint("⚠️ Error loading job details: $e");
      showStyledErrorSnackBar("Error loading job details");
    }
  }



  @override
  void onClose() {
    jobRoleController.dispose();
    minExpController.dispose();
    maxExpController.dispose();
    qualificationController.dispose();
    minSalaryController.dispose();
    maxSalaryController.dispose();
    pincodeController.dispose();
    super.onClose();
  }
}