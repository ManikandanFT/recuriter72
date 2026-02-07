import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/view_profile_screen/controller/view_profile_controller.dart';
import 'package:talent_force_recruiter/app/app_utils/app_regex/auto_cap_formatter.dart';

import '../../../../app_exports/app_exports.dart';


class ViewProfileView extends GetView<ViewProfileController> {
  const ViewProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ViewProfileController>(
      builder: (controller) {

        // return GetBuilder(
    //   init: ViewProfileController(),
    //   builder: (viewProfileController) {
        return Scaffold(
          appBar: AppCustomAppbarWidget(
            title: AppStrings.fillSchoolProfile,
            showBackButton: true,
            onBackTap: () {
              Get.delete<ViewProfileController>();
              Get.back();
            },
          ),

          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
            child: SafeArea(
              child: AppCustomElevatedButtonWidget(
                buttonName: AppStrings.save,
                onPressed: () {
                  // Get.toNamed(AppRoutes.dashBoardScreen);
                controller.onSubmitSchoolDetails();
                },
              ),
            ),
          ),
          backgroundColor: AppColors.backgroundColor,
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30),
                      Center(
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.grey[200],
                              child:
                                 ClipOval(
                            child: _buildProfileImage(controller),
                      ),
                             // viewProfileController.selectedImage !=
                             //      null
                             //      ? ClipOval(
                             //    child: Image.file(
                             //     viewProfileController
                             //          .selectedImage!,
                             //      fit: BoxFit.cover,
                             //      width: 120, // diameter = 2 * radius
                             //      height: 120,
                             //    ),
                             //  )
                             //      : Icon(
                             //    Icons.person,
                             //    size: 60,
                             //    color: Colors.grey.shade300,
                             //  ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () => controller
                                    .editProfilePicture(context),
                                child: Container(
                                  height: 35,
                                  width: 35,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 35),
                      AppCustomTextWidget(
                        text: AppStrings.schoolName,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        showStar: true,
                      ),

                      SizedBox(height: 5),
                      AppCustomTextFieldWidget(
                        textController:
                        controller.schoolNameTextController,
                        focusNode:
                        controller.schoolNameFocusNode,
                        capitalization: TextCapitalization.words,
                        inputFormatters: [
                          AutoCapWordsFormatter(),
                        ],
                      ),
                      AppCustomErrorWidget(
                        errorMsg: controller.schoolNameErrorMsg,
                      ),
                      SizedBox(height: 20),
                      AppCustomTextWidget(
                        text: AppStrings.phoneNumber,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        showStar: true,

                      ),

                      SizedBox(height: 5),
                      AppCustomTextFieldWidget(
                        textController:
                        controller.phoneNumberTextController,
                        capitalization: TextCapitalization.none,
                        readOnly: true,
                        isDisabled: true,

                        focusNode: controller.phoneNumberFocusNode,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          // Allow only numbers
                          LengthLimitingTextInputFormatter(10),
                          // Limit to 10 digits
                        ],
                      ),

                      AppCustomErrorWidget(
                        errorMsg: controller.phoneNumberErrorMsg,
                      ),
                      SizedBox(height: 20),
                      AppCustomTextWidget(
                        text: AppStrings.emailAddress,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        showStar: true,
                      ),

                      SizedBox(height: 5),
                      AppCustomTextFieldWidget(
                        textController: controller
                            .emailAddressTextController,
                        focusNode:
                        controller.emailAddressFocusNode,
                        capitalization: TextCapitalization.none,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      AppCustomErrorWidget(
                        errorMsg:
                        controller.emailAddressErrorMsg,
                      ),
                      SizedBox(height: 20),
                      AppCustomTextWidget(
                        text: AppStrings.schoolAddress,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        showStar: true,
                      ),

                      SizedBox(height: 5),
                      AppCustomTextFieldWidget(
                        textController: controller
                            .schoolAddressTextController,
                        capitalization: TextCapitalization.sentences,
                        focusNode:
                        controller.schoolAddressFocusNode,
                        inputFormatters: [
                          AutoCapWordsFormatter(),
                        ],
                      ),
                      AppCustomErrorWidget(
                        errorMsg:
                        controller.schoolAddressErrorMsg,
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _buildProfileImage(ViewProfileController controller) {
    if (controller.selectedImage != null) {
      // 📸 User-selected image
      return Image.file(
        controller.selectedImage!,
        fit: BoxFit.cover,
        width: 120,
        height: 120,
      );
    } else if (controller.profileImageUrl.value.isNotEmpty) {
      // 🌐 API image from server
      return Image.network(
        controller.profileImageUrl.value,
        fit: BoxFit.cover,
        width: 120,
        height: 120,
        loadingBuilder: (context, child, progress) =>
        progress == null ? child : Center(child: CircularProgressIndicator()),
        errorBuilder: (context, error, stackTrace) =>
            Icon(Icons.person, size: 60, color: Colors.grey.shade300),
      );
    } else {
      // 👤 Default placeholder
      return Icon(
        Icons.person,
        size: 60,
        color: Colors.grey.shade300,
      );
    }
  }

}
