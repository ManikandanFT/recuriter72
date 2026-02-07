///AFTER ADDING PAGINATION
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../../../app_repositories/model/search_job_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_utils/api_constants/api_constants.dart';


class SearchJobController extends GetxController {

  late bool fromSeeAll;

  int limit = 5;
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

    fetchActiveJobs();

    searchTextController.addListener(() {
      filterJobsByRole(searchTextController.text);
    });
  }

  void _scrollListener() {
    if (!scrollController.hasClients) return;

    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      if (!isPaginationLoading && hasMoreData) {
        fetchActiveJobs(isLoadMore: true);
      }
    }
  }

  var searchTextController = TextEditingController();
  var searchFocusNode = FocusNode();

  var jobList = <SearchJobModel>[].obs;
  var filteredList = <SearchJobModel>[].obs;

  /// 🔹 API CALL WITH PAGINATION
  Future<void> fetchActiveJobs({bool isLoadMore = false}) async {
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
        update();
      }

      final result = await apiService.performGetRequest(
        endPoint: ApiConstants.filterJobsApi,
        queryParams: {
          "jobStatus": "active",
          "limit": limit.toString(),
          "offset": offset.toString(),
        },
        successFromJson: (data) {
          final List list = data['data'] ?? [];
          return list
              .map((e) => SearchJobModel.fromJson(e))
              .toList();
        },
        errorFromJson: (_) => <SearchJobModel>[],
      );

      if (result is List<SearchJobModel>) {
        jobList.addAll(result);

        offset = jobList.length;
        hasMoreData = result.length == limit;

        // 🔥 Keep search working while paginating
        filterJobsByRole(searchTextController.text);
      }
    } catch (e) {
      print("❌ API Error: $e");
    } finally {
      isInitialLoading = false;
      isPaginationLoading = false;
      update();
    }
  }

  /// 🔍 SEARCH (supports job role and pincode)
  void filterJobsByRole(String query) {
    if (query.isEmpty) {
      filteredList.assignAll(jobList);
    } else {
      final lowerQuery = query.toLowerCase();
      filteredList.assignAll(
        jobList.where((job) {
          final role = job.jobRole?.toLowerCase() ?? '';
          final pincode = job.pincode?.toLowerCase() ?? '';
          return role.contains(lowerQuery) || pincode.contains(lowerQuery);
        }),
      );

      // Auto-load more data if search results are insufficient
      if (filteredList.length < limit && hasMoreData && !isPaginationLoading) {
        fetchActiveJobs(isLoadMore: true);
      }
    }
    update();
  }
}


// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import '../../../../app_repositories/model/search_job_model.dart';
// import '../../../../app_repositories/network/api_service/api_service.dart';
// import '../../../../app_utils/api_constants/api_constants.dart';
//
// class SearchJobController extends GetxController {
//   late bool fromSeeAll;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fromSeeAll = Get.arguments?['fromSeeAll'] ?? false;
//     fetchActiveJobs();
//
//     // Add listener for search
//     searchTextController.addListener(() {
//       filterJobsByRole(searchTextController.text);
//     });
//   }
//
//   var searchTextController = TextEditingController();
//   var searchFocusNode = FocusNode();
//
//   var isLoading = false.obs;
//   var jobList = <SearchJobModel>[].obs;
//   var filteredList = <SearchJobModel>[].obs;
//
//
//   Future<void> fetchActiveJobs() async {
//     isLoading.value = true;
//     try {
//       final result = await apiService.performGetRequest(
//         endPoint: ApiConstants.filterJobsApi, // add in constants
//         queryParams: {"jobStatus": "active"},
//         successFromJson: (data) {
//           final List list = data['data'] ?? [];
//           final jobs = list.map((e) => SearchJobModel.fromJson(e)).toList();
//           return jobs;
//         },
//         errorFromJson: (error) => [],
//       );
//
//       if (result is List<SearchJobModel>) {
//         jobList.value = result;
//         filteredList.value = result;
//       }
//     } catch (e) {
//       print("❌ API Error: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void filterJobsByRole(String query) {
//     if (query.isEmpty) {
//       filteredList.value = jobList;
//     } else {
//       filteredList.value = jobList
//           .where((job) =>
//       job.jobRole?.toLowerCase().contains(query.toLowerCase()) ?? false)
//           .toList();
//     }
//   }
//
//
// }
