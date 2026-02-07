import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_repositories/model/home_screen_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';

class PostsScreenController extends GetxController {
  /// 🔹 Tabs
  var selectedTab = 0.obs;

  /// 🔹 Loading & error
  var isLoading = false.obs;
  var isPaginationLoading = false.obs;
  bool hasMoreData = true;
  var errorMessage = ''.obs;

  /// 🔹 Pagination
  int limit = 4;
  int offset = 0;

  late ScrollController scrollController;

  /// 🔹 Data
  var jobPosts = <JobPost>[].obs;
  var filteredPosts = <JobPost>[].obs;

  /// 🔹 Search
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  bool get isSearching => searchController.text.trim().isNotEmpty;

  @override
  void onInit() {
    super.onInit();

    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);

    Future.delayed(Duration.zero, () {
      final args = Get.arguments;
      if (args != null && args['postInnerTab'] != null) {
        selectedTab.value = args['postInnerTab'];
      }
      fetchJobs();
    });

    searchController.addListener(filterJobs);
  }

  /// 🔥 Scroll pagination listener
  void _scrollListener() {
    if (!scrollController.hasClients) return;

    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      if (!isPaginationLoading.value && hasMoreData) {
        print("📜 SCROLL TRIGGERED → LOAD MORE");
        fetchJobs(isLoadMore: true);
      }
    }
  }

  /// 🔄 Change tab
  void changeTab(int index) {
    selectedTab.value = index;
    searchController.clear();
    offset = 0;
    hasMoreData = true;
    fetchJobs();
  }

  /// 🌐 API CALL WITH PAGINATION
  Future<void> fetchJobs({bool isLoadMore = false}) async {
    if (isLoadMore && !hasMoreData) return;
    if (isPaginationLoading.value) return;

    if (!isLoadMore) {
      isLoading.value = true;
      offset = 0;
      hasMoreData = true;
      jobPosts.clear();
      filteredPosts.clear();
    } else {
      isPaginationLoading.value = true;
    }

    //update();

    String jobStatus = 'active';
    if (selectedTab.value == 1) jobStatus = 'expired';
    if (selectedTab.value == 2) jobStatus = 'closed';

    print("🚀 API CALL → status=$jobStatus limit=$limit offset=$offset");

    try {
      final response = await apiService.performGetRequest<HomeScreenResponse>(
        endPoint: ApiConstants.filterJobsApi,
        queryParams: {
          'jobStatus': jobStatus,
          'limit': limit.toString(),
          'offset': offset.toString(),
        },
        successFromJson: (json) {
          final data = json['data'] as List;
          final jobs = data.map((e) => JobPost.fromJson(e)).toList();
          return HomeScreenResponse(
            summary: Summary(
              openJobPost: 0,
              totalApplications: 0,
              underReview: 0,
              demoRequest: 0,
              selectedForInterview: 0,
              selectedCandidates: 0,
            ),
            jobPosts: jobs,
          );
        },
        errorFromJson: (_) => HomeScreenResponse(
          summary: Summary(
            openJobPost: 0,
            totalApplications: 0,
            underReview: 0,
            demoRequest: 0,
            selectedForInterview: 0,
            selectedCandidates: 0,
          ),
          jobPosts: [],
        ),
      );

      print("✅ API RESPONSE → fetched ${response.jobPosts.length} items");

      jobPosts.addAll(response.jobPosts);
      offset = jobPosts.length;
      hasMoreData = response.jobPosts.length == limit;

      print("📦 TOTAL ITEMS → ${jobPosts.length}");
      print("📌 HAS MORE DATA → $hasMoreData");

      filterJobs();
    } catch (e) {
      print("❌ API ERROR → $e");
      errorMessage.value = 'server_issue';
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
     // update();
    }
  }

  /// 🔍 Search filter (supports job role and pincode)
  void filterJobs() {
    final query = searchController.text.trim().toLowerCase();

    if (query.isEmpty) {
      filteredPosts.assignAll(jobPosts);
    } else {
      filteredPosts.assignAll(
        jobPosts.where((job) {
          final role = job.jobRole.toLowerCase();
          final pincode = job.pincode.toLowerCase();
          return role.contains(query) || pincode.contains(query);
        }).toList(),
      );

      // Auto-load more data if search results are insufficient
      if (filteredPosts.length < limit && hasMoreData && !isPaginationLoading.value) {
        fetchJobs(isLoadMore: true);
      }
    }
  }

  String get noDataMessage {
    if (selectedTab.value == 0) return "No active jobs found";
    if (selectedTab.value == 1) return "No expired jobs found";
    return "No closed jobs found";
  }

  Future<void> navigateToJobDetail(JobPost post) async {
    String route = AppRoutes.jobDetailActive;

    if (selectedTab.value == 1) {
      route = AppRoutes.jobDetailExpired;
    } else if (selectedTab.value == 0) {
      route = AppRoutes.jobDetailClosed;
    }

    await Get.toNamed(route, arguments: {'jobId': post.jobPostId});
  }
}





//
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import '../../../../app_exports/app_exports.dart';
// import '../../../../app_repositories/model/home_screen_model.dart';
// import '../../../../app_repositories/network/api_service/api_service.dart';
//
//
// class PostsScreenController extends GetxController {
//   var selectedTab = 0.obs;
//   var isLoading = false;
//   var errorMessage = ''.obs;
//
//   var jobPosts = <JobPost>[].obs;
//   var filteredPosts = <JobPost>[].obs;
//
//   final TextEditingController searchController = TextEditingController();
//   final FocusNode searchFocusNode = FocusNode();
//
//   bool get isSearching => searchController.text.trim().isNotEmpty;
//
//   @override
//   void onInit() {
//     super.onInit();
//     Future.delayed(Duration.zero, () {
//       final args = Get.arguments;
//       if (args != null && args['postInnerTab'] != null) {
//         selectedTab.value = args['postInnerTab'];
//       }
//       fetchJobs(); // load data initially
//     });
//
//     // 🔍 Add listener for search
//     searchController.addListener(() {
//       filterJobs();
//     });
//   }
//
//   void changeTab(int index) {
//     selectedTab.value = index;
//     searchController.clear();
//     fetchJobs();
//   }
//
//
//   Future<void> fetchJobs() async {
//     isLoading = true;
//     errorMessage.value = '';
//     update();
//
//     String jobStatus = 'active';
//     if (selectedTab.value == 1) jobStatus = 'expired';
//     if (selectedTab.value == 2) jobStatus = 'closed';
//
//     try {
//       final response = await apiService.performGetRequest<HomeScreenResponse>(
//         endPoint: '/api/filter-jobs',
//         queryParams: {'jobStatus': jobStatus},
//         successFromJson: (json) {
//           final data = json['data'] as List;
//           final jobs = data.map((e) => JobPost.fromJson(e)).toList();
//           return HomeScreenResponse(
//             summary: Summary(
//               openJobPost: 0,
//               totalApplications: 0,
//               underReview: 0,
//               demoRequest: 0,
//               selectedForInterview: 0,
//               selectedCandidates: 0,
//             ),
//             jobPosts: jobs,
//           );
//         },
//         errorFromJson: (json) => HomeScreenResponse(
//           summary: Summary(
//             openJobPost: 0,
//             totalApplications: 0,
//             underReview: 0,
//             demoRequest: 0,
//             selectedForInterview: 0,
//             selectedCandidates: 0,
//           ),
//           jobPosts: [],
//         ),
//       );
//
//       jobPosts.assignAll(response.jobPosts);
//       filteredPosts.assignAll(response.jobPosts); // ✅ copy for search
//
//       if (jobPosts.isEmpty) {
//         errorMessage.value = 'no_data';
//       }
//     } on NoInternetException {
//       errorMessage.value = 'server_issue';
//     } catch (e) {
//       errorMessage.value = 'server_issue';
//     } finally {
//       isLoading = false;
//       update();
//     }
//   }
//
//   // 🔍 Search filter logic
//   void filterJobs() {
//     final query = searchController.text.trim().toLowerCase();
//
//     if (query.isEmpty) {
//       filteredPosts.assignAll(jobPosts);
//     } else {
//       final results = jobPosts.where((job) {
//         final jobRole = job.jobRole?.toLowerCase() ?? '';
//         return  jobRole.contains(query);
//       }).toList();
//       filteredPosts.assignAll(results);
//     }
//   }
//
//   String get noDataMessage {
//     if (selectedTab.value == 0) return "No active jobs found";
//     if (selectedTab.value == 1) return "No expired jobs found";
//     return "No closed jobs found";
//   }
//
//   Future<void> navigateToJobDetail(JobPost post) async {
//     String route = AppRoutes.jobDetailActive;
//
//     if (selectedTab.value == 1) {
//       route = AppRoutes.jobDetailExpired;
//     } else if (selectedTab.value == 2) {
//       route = AppRoutes.jobDetailActive;
//     } else {
//       route = AppRoutes.jobDetailClosed;
//     }
//
//     await Get.toNamed(
//       route,
//       arguments: {'jobId': post.jobPostId},
//     );
//   }
// }
