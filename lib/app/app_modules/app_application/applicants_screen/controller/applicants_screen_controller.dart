import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_repositories/model/home_screen_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_utils/api_constants/api_constants.dart';

class ApplicantsScreenController extends GetxController {
  var isLoading = false.obs;
  var jobList = <JobPost>[].obs;
  var filteredList = <JobPost>[].obs;

  ///PAGINATION
  int limit = 6;
  int offset = 0;
  bool hasMoreData = true;
  bool isPaginationLoading = false;
  late ScrollController scrollController;
  bool isInitialLoading = true;


  var planName = "".obs;
  String errorMessage = "";

  int? activePlanId;

  @override
  void onInit() {
    super.onInit();
    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);

    // Get the instance of HomeScreenController
    final homeController = Get.find<HomeScreenController>();

    // Just read the plan (no reactivity)
    // planName.value = homeController.recruiterPlanId;

    print("📦 Recruiter Plan from HomeScreen: ${planName.value}");


    fetchActiveJobPosts();
  }

  void _scrollListener() {
    if (!scrollController.hasClients) return;

    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      if (!isPaginationLoading && hasMoreData) {
        fetchActiveJobPosts(isLoadMore: true);
      }
    }
  }

  Future<void> fetchActiveJobPosts({bool isLoadMore = false}) async {
    if (isLoadMore && !hasMoreData) return;
    if (isPaginationLoading) return;

    try {
      if (!isLoadMore) {
        isInitialLoading = true;
        errorMessage = '';
        offset = 0;
        hasMoreData = true;
        jobList.clear();
      } else {
        isPaginationLoading = true;
        update();
      }

      print("➡️ API CALL → limit=$limit offset=$offset");

      await apiService.performGetRequest<Map<String, dynamic>>(
        endPoint:
        '${ApiConstants.viewapplicationsEndpoint}?limit=$limit&offset=$offset',
        successFromJson: (data) {

          // planName.value = data['plan_name']?.toString() ?? "";
          // print("📦 PLAN NAME: ${planName.value}");

          if (data["plan_id"] != null) {
            activePlanId = data["plan_id"];
            print("📦 ACTIVE PLAN ID (Applicants): $activePlanId");
          }


          if (data['status'] == "Success" && data['data'] != null) {
            final homeData = HomeScreenResponse.fromJson(data['data']);
            final List<JobPost> apiJobs = homeData.jobPosts ?? [];

            // 🔹 Remove duplicates
            final uniqueJobs = apiJobs.where((newJob) {
              return !jobList.any(
                    (existing) =>
                existing.jobPostId == newJob.jobPostId,
              );
            }).toList();

            jobList.addAll(uniqueJobs);

            // 🔹 Offset always equals list length
            offset = jobList.length;

            // 🔹 Stop pagination correctly
            hasMoreData = uniqueJobs.length == limit;

            if (jobList.isEmpty) {
              errorMessage = 'no_data';
            }

            print("✅ Added: ${uniqueJobs.length}");
            print("🧾 Total: ${jobList.length}");
            print("🔚 hasMoreData: $hasMoreData");
          } else {
            errorMessage = 'server_issue';
          }
          return data;
        },
        errorFromJson: (error) {
          errorMessage = 'server_issue';
          return error;
        },
      );
    } catch (e) {
      errorMessage = 'server_issue';
    } finally {
      isInitialLoading = false;
      isPaginationLoading = false;
      update();
    }
  }
}



