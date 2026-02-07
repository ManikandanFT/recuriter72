import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/fill_your_profile_screen/controller/fill_your_profile_controller.dart';

import '../../../../app_exports/app_exports.dart';

class FillYourProfileView extends GetView<FillYourProfileController> {
  const FillYourProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: FillYourProfileController(),
      builder: (fillYourProfileController) {
        return Scaffold(
          appBar: AppCustomAppbarWidget(
            title: AppStrings.fillSchoolProfile,
            showBackButton: false,
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
            child: SafeArea(
              child: AppCustomElevatedButtonWidget(
                buttonName: AppStrings.save,
                onPressed: () {
                  // Get.toNamed(AppRoutes.dashBoardScreen);
                  fillYourProfileController.onSubmitSchoolDetails();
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
                                  fillYourProfileController.selectedImage !=
                                      null
                                  ? ClipOval(
                                      child: Image.file(
                                        fillYourProfileController
                                            .selectedImage!,
                                        fit: BoxFit.cover,
                                        width: 120, // diameter = 2 * radius
                                        height: 120,
                                      ),
                                    )
                                  : Icon(
                                      Icons.person,
                                      size: 60,
                                      color: Colors.grey.shade300,
                                    ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () => fillYourProfileController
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
                            fillYourProfileController.schoolNameTextController,
                        focusNode:
                            fillYourProfileController.schoolNameFocusNode,
                        capitalization: TextCapitalization.sentences,
                      ),
                      AppCustomErrorWidget(
                        errorMsg: fillYourProfileController.schoolNameErrorMsg,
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
                        isDisabled: true,
                        textController:
                            fillYourProfileController.phoneNumberTextController,
                        focusNode:
                            fillYourProfileController.phoneNumberFocusNode,
                        capitalization: TextCapitalization.none,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          // Allow only numbers
                          LengthLimitingTextInputFormatter(10),
                          // Limit to 10 digits
                        ],
                      ),

                      AppCustomErrorWidget(
                        errorMsg: fillYourProfileController.phoneNumberErrorMsg,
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
                        textController: fillYourProfileController
                            .emailAddressTextController,
                        focusNode:
                            fillYourProfileController.emailAddressFocusNode,
                        capitalization: TextCapitalization.none,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      AppCustomErrorWidget(
                        errorMsg:
                            fillYourProfileController.emailAddressErrorMsg,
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
                        textController: fillYourProfileController
                            .schoolAddressTextController,
                        focusNode:
                            fillYourProfileController.schoolAddressFocusNode,
                        capitalization: TextCapitalization.sentences,
                      ),
                      AppCustomErrorWidget(
                        errorMsg:
                            fillYourProfileController.schoolAddressErrorMsg,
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
}
