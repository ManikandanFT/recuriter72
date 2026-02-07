import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_repositories/local/sharedPreferences_helper.dart';
import '../../../../app_repositories/model/StageResponse.dart';
import '../../../../app_repositories/model/applicant_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_routes/app_routes/app_routes.dart';
import '../../../../app_utils/api_constants/api_constants.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';
import 'applicant_information_controller.dart';

class InterviewDetailController extends GetxController {
  final isWorkExpanded = false.obs;
  final isLoading = false.obs;
  RxList<bool> workExpandStates = <bool>[].obs;

  late ApplicantModel candidate;
  int jobId = 0;
  int sourceTab = 0;

  final positionController = TextEditingController();
  final positionFocus = FocusNode();
  var activePlan = "".obs;

  int? activePlanId;
  final canViewContactInfo = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeFromArguments();
  }

  @override
  void onClose() {
    positionController.dispose();
    positionFocus.dispose();
    super.onClose();
  }

  void _initializeFromArguments() {
    final args = Get.arguments;
    candidate = args['candidate'];
    jobId = args['jobId'] ?? 0;
    sourceTab = args['sourceTab'] ?? 0;

    if (activePlan.value.isEmpty && args['activePlan'] != null) {
      activePlan.value = args['activePlan'].toString();
    }

    activePlanId = args['planId'];

    debugPrint("🟢 Interview Detail Page Opened");
    debugPrint("🟢 Active Plan: ${activePlan.value}");
    debugPrint("🟢 Job ID: $jobId, Source Tab: $sourceTab");
    debugPrint("🟢 Candidate applicationId: ${candidate.applicationId}");

    final workExperienceList = candidate.profile?.workExperience ?? [];
    workExpandStates.value = List.filled(workExperienceList.length, false);

    print("✅ Interview Detail - Job ID: $jobId, Source Tab: $sourceTab");
    print("✅ Candidate applicationId: ${candidate.applicationId}");

    _resolveContactPermission(); // ✅ CALL HERE

    debugPrint("🟢 Interview Detail - PlanId: $activePlanId");
  }


  void _resolveContactPermission() {
    if (activePlanId == null) {
      canViewContactInfo.value = false;
      return;
    }

    final adminCtrl = Get.find<adminSubscriptionPlansController>();
    final plan = adminCtrl.getPlanById(activePlanId!);

    canViewContactInfo.value =
        plan?.limits.showContactDetails ?? false;

    debugPrint("🔐 Interview canViewContactInfo = ${canViewContactInfo.value}");
  }

  String calculateDuration(WorkExperience exp) {
    int _getMonthNumber(String? month) {
      // Handle null or empty month strings
      if (month == null || month.isEmpty) {
        return 1; // Default to January
      }
      try {
        return DateFormat('MMMM').parse(month).month;
      } catch (e) {
        // Fallback if parsing fails
        return 1;
      }
    }

    final start = DateTime(
      exp.fromYear ?? 0,
      _getMonthNumber(exp.fromMonth),
    );

    final end = exp.isPresent == 1
        ? DateTime.now()
        : DateTime(
      exp.toYear ?? 0,
      _getMonthNumber(exp.toMonth),
    );

    int years = end.year - start.year;
    int months = end.month - start.month;

    if (months < 0) {
      years -= 1;
      months += 12;
    }

    if (years < 0) years = 0;

    return "$years yrs $months mon";
  }

  int _monthNumber(String? month) {
    if (month == null) return 1;
    const map = {
      "Jan": 1, "Feb": 2, "Mar": 3, "Apr": 4,
      "May": 5, "Jun": 6, "Jul": 7, "Aug": 8,
      "Sep": 9, "Oct": 10, "Nov": 11, "Dec": 12,
    };
    return map[month] ?? 1;
  }

  Future<void> _handleApiResponse(bool success, int targetTab) async {
    if (success) {
      // Navigate back to applicant information with correct tab
      Get.until((route) => route.settings.name == AppRoutes.applicationinformation);

      // Refresh the data and set correct tab
      if (Get.isRegistered<ApplicantInformationController>()) {
        final applicantController = Get.find<ApplicantInformationController>();
        applicantController.changeTabWithRefresh(targetTab);
      }
    }
  }

  Future<void> uploadOfferLetter({
    required int applicationId,
    required String position,
    required File pdfFile,
  }) async {
    try {
      isLoading.value = true;
      update();

      final uri = Uri.parse("${ApiConstants.baseUrl}/api/send-offer-letter/$applicationId");

      var request = http.MultipartRequest("POST", uri);

      final token = await sharedPreferencesHelper.getAccessToken() ?? "";
      request.headers['Authorization'] = "Bearer $token";

      request.fields['position'] = position;

      request.files.add(
        await http.MultipartFile.fromPath(
          'offer_letter',
          pdfFile.path,
          filename: basename(pdfFile.path),
          contentType: MediaType('application', 'pdf'),
        ),
      );

      debugPrint("📤 Sending offer letter → $uri");
      debugPrint("📄 Fields: ${request.fields}");
      debugPrint("📁 File: ${pdfFile.path}");

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      final data = jsonDecode(response.body);

      debugPrint("📌 Response status code: ${response.statusCode}");
      debugPrint("📌 Response body: ${response.body}");

      if (data['status']?.toString().toLowerCase() == 'success') {
        CustomSnackBarWidget.showSuccess(data['message'] ?? "Offer letter sent!");
        await _handleApiResponse(true, 3); // Selected tab
      } else {
        debugPrint("❌ status ERROR: ${data['message']}");
        showStyledErrorSnackBar("Failed to send offer letter, please Retry");
      }
    } catch (e, stack) {
      debugPrint("❌ API ERROR: $e");
      debugPrint("🪵 Stacktrace: $stack");
      showStyledErrorSnackBar("Error sending offer letter: $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  Future<void> notseletedinterview() async {
    if (candidate.applicationId == null) return;

    isLoading.value = true;
    try {
      final response = await apiService.performPostRequest<StageResponse>(
        endpoint: '/api/interviews-not-selected/${candidate.applicationId}',
        requestBody: {
          "stage": "Not Selected",
          "details": {
            "previousStage": "Offer Letter",
            "reason": "Candidate declined the offer letter"
          }
        },
        successFromJson: (json) => StageResponse.fromJson(json),
        errorFromJson: (json) => StageResponse.fromError(json),
      );

      if (response.success) {
        // Get.snackbar('Success', response.message);
        await _handleApiResponse(true, 4); // Not Selected tab
      } else {
        print("❌ notseletedinterview Error: ${response.message}");
        // Get.snackbar('Error', response.message);
      }
    } catch (e, stack) {
      print("❌ notseletedinterview Exception: $e");
      print(stack);
      // Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  bool canShowContactInfo() {
    return canViewContactInfo.value;
  }
}