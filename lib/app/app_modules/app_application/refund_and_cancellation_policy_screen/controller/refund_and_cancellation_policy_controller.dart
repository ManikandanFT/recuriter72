import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class RefundAndCancellationPolicyController extends GetxController {


  Widget bulletText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ', // bullet point symbol
            style: TextStyle(
                fontSize: 18,
                height: 1.4,
                color: Colors.grey
            ),
          ),
          Expanded(
            child: AppCustomTextWidget(
              text: text,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
              maxLines: null,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}
