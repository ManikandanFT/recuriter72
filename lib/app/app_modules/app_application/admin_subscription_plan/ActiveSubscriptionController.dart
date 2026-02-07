import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../app_repositories/firebase/firebase_service.dart';
import '../../../app_utils/api_constants/api_constants.dart';

class ActiveSubscription {
  final int id;
  final String name;
  final double price;
  final String statusBadge;
  final String startDate;
  final String expiresOn;
  final List<String> content;

  ActiveSubscription({
    required this.id,
    required this.name,
    required this.price,
    required this.statusBadge,
    required this.startDate,
    required this.expiresOn,
    required this.content,
  });

  factory ActiveSubscription.fromJson(Map<String, dynamic> json) {
    return ActiveSubscription(
      id: json['id'],
      name: json['name'],
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      statusBadge: json['status_badge'],
      startDate: json['start_date'],
      expiresOn: json['expires_on'],
      content: List<String>.from(json['content']),
    );
  }
}
class ActiveSubscriptionController extends GetxController {
  Rx<ActiveSubscription?> activePlan = Rx<ActiveSubscription?>(null);
  RxBool isLoading = true.obs;

  bool get isPlanExpired {
    final plan = activePlan.value;
    if (plan == null) return false;

    final expiry = DateTime.tryParse(plan.expiresOn);
    if (expiry == null) return false;

    return DateTime.now().isAfter(expiry);
  }

  @override
  void onInit() {
    super.onInit();
    fetchActivePlan();
  }

  Future<void> fetchActivePlan() async {
    try {
      isLoading.value = true;

      final response = await apiService.performGetRequest(
        endPoint: ApiConstants.subscriptionDetails,
        successFromJson: (json) {
          return ActiveSubscription.fromJson(json['data']);
        },
        errorFromJson: (_) => null,
      );

      activePlan.value = response;
    } catch (e) {
      print("❌ Active plan error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
