import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../../../../app_repositories/model/school_details_get_response_model.dart';
import '../../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../../app_routes/app_routes/app_routes.dart';
import '../../../../../app_utils/api_constants/api_constants.dart';
import '../../../../../app_widgets/app_custom_alertBox_widget/app_custom_alertBox_widget.dart';
import '../../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../../home_screen/controller/home_screen_controller.dart';

class PaymentController extends GetxController {
  late Razorpay razorpay;

  var isLoading = false.obs;

  var schoolDetails = <SchoolDetailsGetData>[].obs;

  var profileName = "".obs;
  var profileImage = "".obs;
  var schoolPhone = "".obs;
  var schoolEmail = "".obs;

  late int _currentSubscriptionId;

  @override
  void onInit() {
    super.onInit();

    razorpay = Razorpay();

    // Event listeners
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    // Fetch school details first
    fetchSchoolDetails();
  }

  /// Fetch School Details API
  Future<void> fetchSchoolDetails() async {
    try {
      isLoading.value = true;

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
        schoolPhone.value = firstSchool.schoolPhoneNumber ?? "";
        schoolEmail.value = firstSchool.schoolEmail ?? "";

        debugPrint("🏫 School Name: ${profileName.value}");
        debugPrint("📞 Phone: ${schoolPhone.value}");
        debugPrint("📧 Email: ${schoolEmail.value}");
      } else {
        debugPrint("⚠️ Failed to fetch school details");
      }
    } catch (e) {
      debugPrint("❌ Error fetching school details: $e");
    } finally {
      isLoading.value = false;
    }
  }



  Future<void> createOrderAndPay({
    required int subscriptionId,
    bool isUpgrade = false,
  }) async {
    try {
      isLoading(true);
      _currentSubscriptionId = subscriptionId;

      dynamic response;

      // 🔥 UPGRADE MODE
      if (isUpgrade) {
        response = await apiService.performPostRequest(
          endpoint: "/api/upgrade-create-order",
          requestBody: {
            "new_plan_id": subscriptionId,
          },
          successFromJson: (data) => data,
          errorFromJson: (data) => data,
        );

        debugPrint("🔥 UPGRADE ORDER API RESPONSE: $response");

        if (response["order"] == null || response["order"]["id"] == null) {
          showStyledErrorSnackBar("Upgrade order creation failed. No order ID received.");
          return;
        }

        String orderId = response["order"]["id"];
        int amount = response["final_payable"]; // UPGRADE payable amount

        openCheckout(amount: amount, orderId: orderId);
        return;
      }

      // 🔥 NORMAL PURCHASE MODE
      response = await apiService.performPostRequest(
        endpoint: "/api/create-order",
        requestBody: {
          "subscription_id": subscriptionId,
        },
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      debugPrint("🎯 NORMAL ORDER API RESPONSE: $response");

      if (response["id"] == null) {
        showStyledErrorSnackBar("Order creation failed. No order ID received.");
        return;
      }

      String orderId = response["id"];
      int amount = response["amount"];

      openCheckout(amount: amount, orderId: orderId);
    } catch (e) {
      debugPrint("❌ createOrderAndPay ERROR: $e");
      showStyledErrorSnackBar("Unable to create order.");
    } finally {
      isLoading(false);
    }
  }


  // Future<void> createOrderAndPay({required int subscriptionId}) async {
  //
  //   try {
  //     isLoading(true);
  //     _currentSubscriptionId = subscriptionId;
  //     final response = await apiService.performPostRequest(
  //       endpoint: "/api/create-order",
  //       requestBody: {
  //         "subscription_id": subscriptionId,
  //       },
  //       successFromJson: (data) => data,
  //       errorFromJson: (data) => data,
  //     );
  //
  //     debugPrint("🎯 ORDER API RAW RESPONSE: $response");
  //
  //     // Your API returns Razorpay Order JSON → check `id`
  //     if (response["id"] == null) {
  //       _showError("Order creation failed. No order ID received.");
  //       return;
  //     }
  //
  //     String orderId = response["id"];        // Razorpay Order ID
  //     int amount = response["amount"];
  //     // Amount in paise
  //
  //     debugPrint("🟢 ORDER CREATED SUCCESSFULLY");
  //     debugPrint("Order ID : $orderId");
  //     debugPrint("Amount   : $amount");
  //
  //     openCheckout(
  //       amount: amount,
  //       orderId: orderId,
  //     );
  //   } catch (e) {
  //     debugPrint("❌ createOrderAndPay ERROR: $e");
  //     _showError("Unable to create order.");
  //   } finally {
  //     isLoading(false);
  //   }
  // }



  /// Open Razorpay checkout only if school details are loaded
  void openCheckout({required int amount, required String orderId}) {
    if (isLoading.value) {
      // Show loading dialog
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false, // prevent closing by tapping outside
      );
      // Wait until loading is done
      ever(isLoading, (value) {
        if (value == false) {
          Get.back(); // Close loading dialog
          openCheckout(amount: amount,orderId: orderId); // Retry opening Razorpay
        }
      });
      return;
    }
    if (profileName.value.isEmpty ||
        schoolEmail.value.isEmpty ||
        schoolPhone.value.isEmpty) {
      showStyledErrorSnackBar("School details not available. Cannot proceed with payment.");
      return;
    }

    debugPrint("🔥 Opening Razorpay with:");
    debugPrint("Name: ${profileName.value}");
    debugPrint("Email: ${schoolEmail.value}");
    debugPrint("Phone: ${schoolPhone.value}");

    var options = {
      'key': ',
      'amount': amount,
      'order_id': orderId,
      'name': 'Subashree Enterprises',
      'description': 'Subscription Test Payment',
      'method': {
        'netbanking': true,
        'card': true,
        'upi': true,
        'wallet': false,
        'paylater': false,
        'emi': false,
      },
      'prefill': {
        'name': profileName.value.toString(),
        'email': schoolEmail.value.toString(),
        'contact': schoolPhone.value.toString(),
      },
      'theme': {'color': '#0DAC4A'}
    };

    try {
      razorpay.open(options);
    } catch (e, stack) {
      debugPrint("❌ RAZORPAY OPEN ERROR: $e");
      debugPrint(stack.toString());
      showStyledErrorSnackBar("Unable to open Razorpay. Please try again.");
    }
  }


  void showLoadingDialog() {
    Get.dialog(
      Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
  }

  void hideLoadingDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }


  Future<void> verifyPayment({
    required String orderId,
    required String paymentId,
    required String signature,
    required int subscriptionId,
  }) async {
    try {

      showLoadingDialog();
      isLoading(true);

      final response = await apiService.performPostRequest(
        endpoint: "/api/verify-payment",
        requestBody: {
          "order_id": orderId,
          "payment_id": paymentId,
          "signature": signature,
          "subscription_id": subscriptionId, // If dynamic, pass variable
        },
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      debugPrint("🟢 VERIFY PAYMENT RESPONSE: $response");

      hideLoadingDialog();
      if (response["code"] == 200) {

        // Already verified
        if (response["message"] == "Payment already verified earlier") {
          showStyledErrorSnackBar("Payment already verified.So Cannot be reprocess");
          return;
        }

        // Fresh activation
        if (response["status"] == "Success" ||
            response["status"] == "SUCCESS") {

          final plan = response["data"]["plan"];
          final jobLimit = response["data"]["job_limit"];
          final applicantLimit = response["data"]["applicants_limit"];

          // Show success popup
          _showSuccess("Plan activated successfully!\nPlan: $plan");

          // TODO: Update subscription locally if needed
        }
      } else {
        showStyledErrorSnackBar("Payment verification failed!");
      }

    } catch (e) {
      debugPrint("❌ VERIFY PAYMENT ERROR: $e");
      showStyledErrorSnackBar("Verification failed. Please contact support.");
    } finally {
      isLoading(false);
    }
  }

  /// Payment success handler
  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    debugPrint("✔ PAYMENT SUCCESS ---------------------------");
    debugPrint("Payment ID : ${response.paymentId}");
    debugPrint("Order ID   : ${response.orderId}");
    debugPrint("Signature  : ${response.signature}");
    debugPrint("---------------------------------------------");

    await verifyPayment(
      orderId: response.orderId!,
      paymentId: response.paymentId!,
      signature: response.signature!,
      subscriptionId: _currentSubscriptionId, // store this when creating order
    );
    // _showSuccess("Payment Successful!");
  }

  /// Payment failed handler
  void _handlePaymentError(PaymentFailureResponse response)async  {
    String msg = response.message?.replaceAll("null", "").trim() ?? "Something went wrong.";

    debugPrint("❌ PAYMENT FAILED ---------------------------");
    debugPrint("Code    : ${response.code}");
    debugPrint("Message : $msg");
    debugPrint("---------------------------------------------");

    showStyledErrorSnackBar("Payment Failed: $msg");

  }



  /// Wallet selected handler
  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint("⚡ External Wallet Selected: ${response.walletName}");
    showStyledErrorSnackBar("Wallet Selected: ${response.walletName}");
  }

  @override
  void onClose() {
    razorpay.clear();
    super.onClose();
  }


  void testSuccessFlow() {
    _showSuccess("Test payment success! 🎉");
  }

  // ---------------- UI Helpers ----------------
  void _showSuccess(String message) {

    AppCustomAlertBox.show(
      message: message,
      context: Get.context!,
      showButton: true,
      onButtonPressed: () {
        Get.back();
        final homeController = Get.find<HomeScreenController>();
        homeController.loadAllData();  // refresh before going back
        Get.offAllNamed(
          AppRoutes.dashBoardScreen,
          arguments: {'selectedTab': 0},
        );
      },

    );
  }

  void _showError(String message) {

    AppCustomAlertBox.show(
      message: message,
      context: Get.context!,
      showButton: true,
      onButtonPressed: () {
        Get.back();
      },
    );
    // Get.defaultDialog(
    //   title: "Error",
    //   middleText: message,
    //   titleStyle: const TextStyle(color: Colors.red),
    //   backgroundColor: Colors.white,
    //   confirm: ElevatedButton(
    //     onPressed: () => Get.back(),
    //     child: const Text("OK"),
    //   ),
    // );
  }

  void _showInfo(String message) {

    AppCustomAlertBox.show(
      message: message,
      context: Get.context!,
      showButton: true,
      onButtonPressed: () {
        Get.back();
      },
    );
    // Get.defaultDialog(
    //   title: "Info",
    //   middleText: message,
    //   backgroundColor: Colors.white,
    //   confirm: ElevatedButton(
    //     onPressed: () => Get.back(),
    //     child: const Text("OK"),
    //   ),
    // );
  }
}






