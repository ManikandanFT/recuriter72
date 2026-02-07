

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/renew_subscription/controller/renew_subscription_controller.dart';
import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/view/subscription_plans_view.dart';




class RenewSubscriptionScreen extends StatelessWidget {
  const RenewSubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RenewSubscriptionController>();
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppCustomAppbarWidget(
        title: AppStrings.renewSubscription,
          showBackButton: true,
          onBackTap: () {

            Get.back();
          }

      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.plans.isEmpty) {
          // return const Center(child: Text("No plans available"));
          return const Center(child: AppCustomTextWidget(
              text:"No plans available", fontSize: 16, fontWeight: FontWeight.w600));
        }

        if (controller.currentPlan == null) {
          return const Center(child: AppCustomTextWidget(
              text:"No active subscription found", fontSize: 16, fontWeight: FontWeight.w600));
        }

        final current = controller.currentPlan!;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- PLAN + BADGE ----------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppCustomTextWidget(
                    text: "Plan: ${current.name}",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkGreyColor,
                  ),
                GestureDetector(
                    child: AppCustomTextWidget(
                      text: AppStrings.changePlan,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,),
                    onTap: () {
                      SubscriptionController sc;

                      if (Get.isRegistered<SubscriptionController>()) {
                        sc = Get.find<SubscriptionController>();
                      } else {
                        sc = Get.put(SubscriptionController());
                      }

                      Get.put(SubscriptionController());
                      Get.dialog(const SubscriptionDialog());
                     // Get.toNamed(AppRoutes.subscriptionPlans);
                    }

                  // onTap: (){
                  //   final sc = Get.find<SubscriptionController>();
                  //   sc.isProLimited.value = true;
                  //   Get.toNamed(AppRoutes.subscriptionPlans);}
                )

                ],
              ),

              const SizedBox(height: 16),

              // ---------------- PRICE ----------------
              Row(
                children: [
                  AppCustomTextWidget(
                    text: "₹ ${current.price}",
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkGreyColor,
                  ),
                  AppCustomTextWidget(
                    text: " / ${current.timespan}",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkGreyColor,
                  ),
                ],
              ),




              const SizedBox(height: 20),

              // ---------------- FEATURES ----------------

              const SizedBox(height: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: current.content.map((e) => _benefitItem(e)).toList(),
              ),



              const SizedBox(height: 180),
              // ------------------ Price ------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "₹ ${current.price}",
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(width: 3),
                  Text(
                    "/ ${current.timespan}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              // ---------------- BUTTON ----------------
              Center(
                child: _upgradeButton(current.name),
              ),


              const SizedBox(height: 20),

              // ---------------- TERMS ----------------
              _termsRow(),
            ],
          ),
        );
      }),
    );
  }

  // ---------------- CONDITIONAL BUTTON ----------------
  Widget _upgradeButton(String planName) {
    String buttonText = AppStrings.renewSubscription;
    return Center(
    child: SizedBox(
      width: double.infinity,
        height: 40,
        child:

    ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      onPressed: () {
        SubscriptionController sc;

        if (Get.isRegistered<SubscriptionController>()) {
          sc = Get.find<SubscriptionController>();
        } else {
          sc = Get.put(SubscriptionController());
        }

        Get.put(SubscriptionController());
        Get.dialog(const SubscriptionDialog());

      },

   child: Row(mainAxisSize: MainAxisSize.min,
     children: [
      Text(
        buttonText,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),

    ]
    )
    )));
  }


  Widget _benefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check, color: AppColors.primary, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: AppCustomTextWidget(
                text: text,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black87,
                overflow: TextOverflow.visible),
            // child: Text(
            //   text,
            //   style: const TextStyle(fontSize: 14, color: Colors.black87),
            // ),
          ),
        ],
      ),
    );
  }

  Widget _termsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.termsAndConditionsScreen),
          child: Column(
            children: [
              const AppCustomTextWidget(
                text: AppStrings.termsOfService,
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w400,
              ),
              Container(height: 1, width: 100, color: Colors.grey),
            ],
          ),
        ),
        const Text("  ·  ", style: TextStyle(color: Colors.grey)),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.privacyPolicyScreen),
          child: Column(
            children: [
              const AppCustomTextWidget(
                text: AppStrings.privacyPolicy,
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w400,
              ),
              Container(height: 1, width: 85, color: Colors.grey),
            ],
          ),
        ),
      ],
    );
  }
}
