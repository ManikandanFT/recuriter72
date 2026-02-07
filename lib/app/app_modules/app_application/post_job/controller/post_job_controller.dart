import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../app_repositories/model/job_category_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_routes/app_routes/app_routes.dart';
import '../../../../app_utils/api_constants/api_constants.dart';
import '../../../../app_widgets/app_custom_alertBox_widget/app_custom_alertBox_widget.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_widgets/app_custom_premiumPlan_dailog_widget/app_custom_premiumPlan_widget.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';
import '../../admin_subscription_plan/admin_subscription_plan_model.dart';
import '../../subscription/subscription_plans/controller/subscription_plans_controller.dart';

class PostjobController extends GetxController {


  final jobRoleController = TextEditingController();
  final minExpController = TextEditingController();
  final maxExpController = TextEditingController();
  final qualificationController = TextEditingController();
  final minSalaryController = TextEditingController();
  final maxSalaryController = TextEditingController();
  final pincodeController = TextEditingController();
  final endDateController = TextEditingController();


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

  String get cleanMinSalary {
    return minSalaryController.text
        .replaceAll(RegExp(r'[^0-9]'), ''); // Remove ₹, commas, spaces
  }

  String get cleanMaxSalary {
    return maxSalaryController.text
        .replaceAll(RegExp(r'[^0-9]'), '');
  }

  var isLoading = false.obs;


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
        endPoint: ApiConstants.educationQualificationLevelsdropdownEndpoint,
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      if (result['status'] == 'Success' && result['data'] != null) {
        final List<dynamic> results = result['data'];
        qualificationList = results
            .map((e) => e['education_qualification_list'].toString().trim())
            .toSet() // remove duplicates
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

  // Future<void> fetchEducationQualification() async {
  //   try {
  //     final result = await apiService.performGetRequest(
  //       endPoint:ApiConstants.educationQualificationLevelsdropdownEndpoint,
  //       successFromJson: (data) => data,
  //       errorFromJson: (data) => data,
  //     );
  //
  //     if (result['status'] == 'Success' && result['data'] != null) {
  //       final List<dynamic> results = result['data'];
  //       qualificationList = results
  //           .map((e) => e['education_qualification_list'].toString())
  //           .toList();
  //     } else {
  //       qualificationList = [];
  //     }
  //
  //     update();
  //   } catch (e) {
  //     debugPrint("⚠️ Failed to load qualifications: $e");
  //     qualificationList = [];
  //     update();
  //   }
  // }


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

    // if (minSalaryController.text.isEmpty || maxSalaryController.text.isEmpty) {
    //   salaryErrorMsg.value = AppStrings.pleaseEnterSalary;
    //   isValid = false;
    // }

    final minSalary = int.tryParse(cleanMinSalary) ?? 0;
    final maxSalary = int.tryParse(cleanMaxSalary) ?? 0;

    if (minSalaryController.text.isEmpty || maxSalaryController.text.isEmpty) {
      salaryErrorMsg.value = AppStrings.pleaseEnterSalary;
      isValid = false;
    }
    else if (minSalary < 1000) {
      salaryErrorMsg.value = "Minimum salary must be at least ₹1,000";
      isValid = false;
    }
    else if (maxSalary < minSalary) {
      salaryErrorMsg.value = "Maximum salary cannot be less than minimum salary";
      isValid = false;
    }

    if (pincodeController.text.isEmpty) {
      pincodeErrorMsg.value = AppStrings.pleaseEnterPincode;
      isValid = false;
    } else if (!appValidations.validatePinCode(pinCode: pincodeController.text)) {
      pincodeErrorMsg.value = AppStrings.pleaseEnterValidPincode;
      isValid = false;
    }

    if (endDateController.text.isEmpty) {
      endDateErrorMsg.value = AppStrings.pleaseenterenddate;
      isValid = false;
    }

    update();
    return isValid;
  }


  void submitPostJob(BuildContext context) async {

    if (isLoading.value) return;

    if (validatePostJobForm()) {
      try {

        isLoading.value = true;
        // 🔹 Prepare request body
        final requestBody = {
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

        // 🔹 Call API using your ApiService
        final result = await apiService.performPostRequest(
          endpoint: ApiConstants.postjobEndpoint,
          requestBody: requestBody,
          successFromJson: (data) => data,
          errorFromJson: (data) => data,
        );

        debugPrint("✅ Job Post API Response: $result");

        final statusCode = result["code"];
        final message = result["message"] ?? "Something went wrong.";

        // 🔹 Check API success

        isLoading.value = false;

        if (result["status"] == "Success") {
          final data = result["data"];
          final jobDetails = data["job_details"];
          final jobId = data["job_post_id"];

          // 🧾 Print all success details for testing
          debugPrint("🎯 Job Post Created Successfully!");
          debugPrint("📋 Plan Used: ${data["plan_used"]}");
          debugPrint("📉 Remaining Posts: ${data["remaining_posts"]}");
          debugPrint("🆔 Job Post ID: $jobId");
          debugPrint("🧠 Job Details:");
          debugPrint("   • Role: ${jobDetails["job_role"]}");
          debugPrint("   • Subject: ${jobDetails["subject"]}");
          debugPrint("   • Work Type: ${jobDetails["work_type"]}");
          debugPrint("   • Experience: ${jobDetails["experience_min"]} - ${jobDetails["experience_max"]}");
          debugPrint("   • Compartment: ${jobDetails["compartment_level"]}");
          debugPrint("   • Qualification: ${jobDetails["education_qualification"]}");
          debugPrint("   • Salary: ₹${jobDetails["expected_salary_min"]} - ₹${jobDetails["expected_salary_max"]}");
          debugPrint("   • End Date: ${jobDetails["end_date"]}");
          debugPrint("   • Posted Text: ${jobDetails["posted_text"]}");

          debugPrint("🧾 FULL API RESPONSE: $result");


          // ✅ Success Alert
          AppCustomAlertBox.show(
            context: context,
            title: AppStrings.congratulations,
            message: AppStrings.jobpostsuccessfully,
            buttonText: "OK",
            showButton: true,
            onButtonPressed: () {
              Get.back();
              // Get.toNamed(AppRoutes.jobdetail, arguments: {'jobId': jobId});

              // if (Get.isRegistered<HomeScreenController>()) {
              //   Get.delete<HomeScreenController>(force: true); // dispose it completely
              // }

              Get.offAllNamed(
                AppRoutes.dashBoardScreen,
                arguments: {'selectedTab': 0}, // 0 → Active tab
              );

            },
          );
        }
        else if (result["status"] == "LIMIT_REACHED" || result["code"] == 403) {

          final int? planId = result["plan_id"];

          if (planId == null) {
            showStyledErrorSnackBar("Subscription plan id missing");
            return;
          }

          final adminPlanCtrl =
          Get.find<adminSubscriptionPlansController>();

          final AdminSubscriptionPlan? plan =
          adminPlanCtrl.getPlanById(planId);

          if (plan == null) {
            showStyledErrorSnackBar("Subscription plan not configured by admin");
            return;
          }

          /// 🔹 Unlimited plan safety
          if (plan.isUnlimited) {
            showStyledErrorSnackBar(
              "Unlimited plan reached limit – backend issue",
            );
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
              Get.put(SubscriptionController());
              Get.dialog( SubscriptionDialog());
            },
          );
        }


        // else if (result["status"] == "LIMIT_REACHED" || result["code"] == 403)
        // {
        //   final planName = result["plan_name"] ?? "";
        //
        //   if (planName == "Free") {
        //     showSimpleConfirmDialog(
        //       context: Get.context!,
        //       title: "Post Limit Reached",
        //       icon: Image.asset("assets/images/stop_image.jpeg", height: 24, width: 24),
        //       boldMessage:
        //       "You’re currently on the Free Plan",
        //       lightMessage:
        //       "which allows only 1 job post per month. Upgrade to a Enterprise Plan to post unlimited jobs and unlock additional benefits.",
        //       okText: AppStrings.viewPlans,
        //       cancelText: AppStrings.maybeLater,
        //       onOk: () {
        //         // Navigate to pricing
        //         // Get.toNamed(AppRoutes.pricingPlanScreen);
        //       },
        //     );
        //
        //   } else if (planName == "Pro") {
        //
        //     final sc = Get.put(SubscriptionController());
        //     showSimpleConfirmDialog(
        //       context: Get.context!,
        //       title: "Post Limit Reached",
        //       icon: Image.asset("assets/images/stop_image.jpeg", height: 24, width: 24),
        //       boldMessage:
        //       "You're currently on Pro Plan",
        //       lightMessage:
        //       "which allows only 5 job post per month. Upgrade to Enterprise Plan to unlock unlimited jobs and unlock additional benefits.",
        //       okText: AppStrings.viewPlans,
        //       // forcePlan: "Enterprise",
        //       cancelText: AppStrings.maybeLater,
        //       onOk: () {
        //         // Navigate to pricing
        //         // Get.toNamed(AppRoutes.pricingPlanScreen);
        //       },
        //     );
        //
        //   } else {
        //     // Optional for unknown plans
        //     AppCustomAlertBox.show(
        //       context: context,
        //       title: "Limit Reached",
        //       message: result["message"] ?? "",
        //       buttonText: "OK",
        //       showButton: true,
        //       onButtonPressed: () => Get.back(),
        //     );
        //   }
        // }
        else {
          showStyledErrorSnackBar("Failed to post job: ${message}");

          // AppCustomAlertBox.show(
          //   context: context,
          //   title: "Error",
          //   message: message,
          //   buttonText: "OK",
          //   showButton: true,
          //   onButtonPressed: () => Get.back(),
          // );
        }
      } catch (e) {
        debugPrint("⚠️ Post Job API Error: $e");

        showStyledErrorSnackBar("Failed to repost job: $e");

        // AppCustomAlertBox.show(
        //   context: context,
        //   title: "Oops",
        //   message: "Failed to create job post.\n$e",
        //   buttonText: "OK",
        //   showButton: true,
        //   onButtonPressed: () => Get.back(),
        // );

      }
    } else {
      debugPrint("❌ Validation failed");
    }
  }



  // void submitPostJob(BuildContext context) {
  //   if (validatePostJobForm()) {
  //     AppCustomAlertBox.show(
  //       context: context,
  //       title: AppStrings.congratulations,
  //       message: AppStrings.jobpostsuccessfully,
  //       buttonText: "OK",
  //       showButton: true,
  //       onButtonPressed: () {
  //         Get.back();
  //         Get.offNamed(AppRoutes.jobdetail);
  //       },
  //     );
  //   } else {
  //     debugPrint("Validation failed");
  //   }
  // }


  @override
  void onInit() {
    super.onInit();
    fetchSubjects();
    fetchWorkType();
    fetchCompartmentLevels();
    fetchEducationQualification();

    final now = DateTime.now();
    final futureDate = now.add(const Duration(days: 30));
    endDateController.text = DateFormat("dd MMM yyyy").format(futureDate);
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
    endDateController.dispose();
    super.onClose();
  }
}
