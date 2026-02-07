import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../app_exports/app_exports.dart';
import '../../../../app_repositories/model/applicant_model.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';

class NotSelectedDetailController extends GetxController {
  final isWorkExpanded = false.obs;
  final isLoading = false.obs;

  RxList<bool> workExpandStates = <bool>[].obs;


  late ApplicantModel candidate;
  int jobId = 0;

  var activePlan = "".obs;

  int? activePlanId;
  final canViewContactInfo = false.obs;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    candidate = args['candidate'];
    jobId = args['jobId'] ?? 0; // fetch jobId from arguments

    activePlanId = args['planId'];

    // ✅ Print for debug
    print("Job ID received in detail controller: $jobId");
    print("Candidate applicationId: ${candidate.applicationId}");

    final workExperienceList = candidate.profile?.workExperience ?? [];

    workExpandStates.value =
        List.filled(workExperienceList.length, false);

    print("Work expand list created for ${workExpandStates.length} items");

    if (activePlan.value.isEmpty && args['activePlan'] != null) {
      activePlan.value = args['activePlan'].toString();
    }

    print("✅ the plaN IS  ${activePlan.value} items");

    _resolveContactPermission(); // ✅ CALL HERE

    debugPrint("✅ notselectdeatil Detail - PlanId: $activePlanId");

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

  /// month name → number
  int _monthNumber(String? month) {
    if (month == null) return 1;
    const map = {
      "Jan": 1, "Feb": 2, "Mar": 3, "Apr": 4,
      "May": 5, "Jun": 6, "Jul": 7, "Aug": 8,
      "Sep": 9, "Oct": 10, "Nov": 11, "Dec": 12,
    };
    return map[month] ?? 1;
  }

  bool canShowContactInfo() {
    return canViewContactInfo.value;
  }

}