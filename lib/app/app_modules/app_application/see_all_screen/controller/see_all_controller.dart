

///AFTER ADDING PAGINATION

import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../../../app_repositories/model/home_screen_model.dart';
import '../../../../app_repositories/model/search_job_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_utils/api_constants/api_constants.dart';

class SeeAllController  extends GetxController {
  late bool fromSeeAll;

  /// PAGINATION
  int limit = 4;
  int offset = 0;
  bool hasMoreData = true;
  bool isPaginationLoading = false;
  bool isInitialLoading = true;
  late ScrollController scrollController;


  @override
  void onInit() {
    super.onInit();
    fromSeeAll = Get.arguments?['fromSeeAll'] ?? false;

    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);

    fetchActiveJobPosts();

    searchTextController.addListener(() {
      filterJobs(searchTextController.text);
    });
  }

  void _scrollListener() {
    if (!scrollController.hasClients) return;

   // print("pixels: ${scrollController.position.pixels}");
    //print("max: ${scrollController.position.maxScrollExtent}");

    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      if (!isPaginationLoading && hasMoreData) {
        fetchActiveJobPosts(isLoadMore: true);
      }
    }
  }

  var searchTextController = TextEditingController();
  var searchFocusNode = FocusNode();

  var isLoading = false.obs;
  var jobList = <JobPost>[].obs;
  var filteredList = <JobPost>[].obs;

  /// 🔹 Fetch active jobs from API

  Future<void> fetchActiveJobPosts({bool isLoadMore = false}) async {
    if (isLoadMore && !hasMoreData) return;
    if (isPaginationLoading) return;

    try {
      if (!isLoadMore) {
        isInitialLoading = true;
        offset = 0;
        hasMoreData = true;
        jobList.clear();
      } else {
        isPaginationLoading = true;
        update(); // 👈 force UI refresh
      }

      print("➡️ API CALL → limit=$limit offset=$offset");

      final result = await apiService.performGetRequest(
        endPoint:
        '${ApiConstants.seeAllActiveJobsApi}?limit=$limit&offset=$offset',
        successFromJson: (data) {
          if (data['status'] == 'Success' && data['data'] != null) {
            final homeData = HomeScreenResponse.fromJson(data['data']);
            return homeData.jobPosts ?? <JobPost>[];
          }
          return <JobPost>[];
        },
        errorFromJson: (error) {
          return <JobPost>[];
        },
      );

      if (result is List<JobPost>) {
        // 🔹 Remove duplicates
        final uniqueJobs = result.where((newJob) {
          return !jobList.any(
                (existing) => existing.jobPostId == newJob.jobPostId,
          );
        }).toList();

        jobList.addAll(uniqueJobs);
       // filteredList.value = jobList;
        filterJobs(searchTextController.text);


        offset = jobList.length;
        //hasMoreData = uniqueJobs.length == limit;
        hasMoreData = uniqueJobs.isNotEmpty;


        print("✅ Added: ${uniqueJobs.length}");
        print("🧾 Total: ${jobList.length}");
      }

    } catch (e) {
      print("⚠️ Exception: $e");
    } finally {
      isInitialLoading = false;
      isPaginationLoading = false;
      update();
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;

      if (scrollController.position.maxScrollExtent == 0 &&
          hasMoreData &&
          !isPaginationLoading) {
        fetchActiveJobPosts(isLoadMore: true);
      }
    });

  }

  /// 🔹 Filter jobs by job_role and pincode

  void filterJobs(String query) {
    if (query.isEmpty) {
      filteredList.assignAll(jobList);
    } else {
      final lowerQuery = query.toLowerCase();
      filteredList.assignAll(
        jobList.where((job) {
          final role = job.jobRole.toLowerCase();
          final pincode = job.pincode.toLowerCase();
          return role.contains(lowerQuery) || pincode.contains(lowerQuery);
        }),
      );

      // Auto-load more data if search results are insufficient
      if (filteredList.length < limit && hasMoreData && !isPaginationLoading) {
        fetchActiveJobPosts(isLoadMore: true);
      }
    }
    update();
  }



}




// import 'package:get/get.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import '../../../../app_repositories/model/home_screen_model.dart';
// import '../../../../app_repositories/model/search_job_model.dart';
// import '../../../../app_repositories/network/api_service/api_service.dart';
// import '../../../../app_utils/api_constants/api_constants.dart';
//
// class SeeAllController  extends GetxController{
//   late bool fromSeeAll;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fromSeeAll = Get.arguments?['fromSeeAll'] ?? false;
//
//     fetchActiveJobPosts();
//
//     // Search listener
//     searchTextController.addListener(() {
//       filterJobs(searchTextController.text);
//     });
//
//   }
//
//   var searchTextController = TextEditingController();
//   var searchFocusNode = FocusNode();
//
//   var isLoading = false.obs;
//   var jobList = <JobPost>[].obs;
//   var filteredList = <JobPost>[].obs;
//
//   /// 🔹 Fetch active jobs from API
//   Future<void> fetchActiveJobPosts() async {
//     isLoading.value = true;
//     try {
//       final result = await apiService.performGetRequest(
//         endPoint: ApiConstants.seeAllActiveJobsApi,
//         successFromJson: (data) {
//           if (data['status'] == 'Success' && data['data'] != null) {
//             final jsonData = data['data'];
//             final homeData = HomeScreenResponse.fromJson(jsonData);
//             return homeData.jobPosts;
//           }
//           return <JobPost>[];
//         },
//         errorFromJson: (error) {
//           print("❌ Error fetching jobs: ${error['message']}");
//           return <JobPost>[];
//         },
//       );
//
//       if (result is List<JobPost>) {
//         jobList.value = result;
//         filteredList.value = result;
//         print("✅ Loaded ${result.length} active job posts");
//       }
//     } catch (e) {
//       print("⚠️ Exception while fetching: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   /// 🔹 Filter jobs by job_role
//   void filterJobs(String query) {
//     if (query.isEmpty) {
//       filteredList.value = jobList;
//     } else {
//       filteredList.value = jobList
//           .where((job) =>
//           job.jobRole.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//     }
//   }
//
//
//
// }