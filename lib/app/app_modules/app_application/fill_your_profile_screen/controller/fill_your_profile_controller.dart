import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

import '../../../../app_repositories/local/sharedPreferences_helper.dart';
import '../../../../app_repositories/model/school_details_response_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../../../app_widgets/app_custom_subscription_widget/app_custom_free_subscription_widget.dart';

class FillYourProfileController extends GetxController {
// TextEditingControllers
  var schoolNameTextController = TextEditingController();
  var phoneNumberTextController = TextEditingController();
  var emailAddressTextController = TextEditingController();
  var schoolAddressTextController = TextEditingController();

// FocusNodes
  var schoolNameFocusNode = FocusNode();
  var phoneNumberFocusNode = FocusNode();
  var emailAddressFocusNode = FocusNode();
  var schoolAddressFocusNode = FocusNode();

// Reactive Error Messages
  var schoolNameErrorMsg = "".obs;
  var phoneNumberErrorMsg = "".obs;
  var emailAddressErrorMsg = "".obs;
  var schoolAddressErrorMsg = "".obs;

  File? selectedImage;
  var selectedImagePath = "";
  var selectedPdfPath = "";
  final imagePicker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    loadPhoneNumberFromPrefs();
  }
  Future<void> loadPhoneNumberFromPrefs() async {
    final phone = await sharedPreferencesHelper.getPhoneNumber();

    if (phone != null && phone.isNotEmpty) {
      phoneNumberTextController.text = phone;
      debugPrint("📲 Auto-filled phone number: $phone");
    }
  }



  bool validateSchoolDetails() {
    bool isValid = true;

    // Reset all error messages
    schoolNameErrorMsg.value = "";
    phoneNumberErrorMsg.value = "";
    emailAddressErrorMsg.value = "";
    schoolAddressErrorMsg.value = "";

    // Validate School Name
    if (schoolNameTextController.text.isEmpty) {
      schoolNameErrorMsg.value = AppStrings.pleaseEnterSchoolName;
      isValid = false;
    } else if (!appValidations.validateName(name: schoolNameTextController.text)) {
      schoolNameErrorMsg.value = AppStrings.pleaseEnterValidSchoolName;
      isValid = false;
    }

    // Validate Phone Number
    if (phoneNumberTextController.text.isEmpty) {
      phoneNumberErrorMsg.value = AppStrings.pleaseEnterPhoneNumber;
      isValid = false;
    } else if (!appValidations.validatePhoneNumber(
        usaPhoneNumber: phoneNumberTextController.text)) {
      phoneNumberErrorMsg.value = AppStrings.pleaseEnterValidPhoneNumber;
      isValid = false;
    }

    // Validate Email Address
    if (emailAddressTextController.text.isEmpty) {
      emailAddressErrorMsg.value = AppStrings.pleaseEnterEmailAddress;
      isValid = false;
    } else if (!appValidations.validateEmail(
        email: emailAddressTextController.text)) {
      emailAddressErrorMsg.value = AppStrings.pleaseEnterValidEmailAddress;
      isValid = false;
    }

    // Validate School Address
    if (schoolAddressTextController.text.isEmpty) {
      schoolAddressErrorMsg.value = AppStrings.pleaseEnterSchoolAddress;
      isValid = false;
    } else if (!appValidations.validateText(
        text: schoolAddressTextController.text)) {
      schoolAddressErrorMsg.value = AppStrings.pleaseEnterValidAddress;
      isValid = false;
    }

    return isValid;
  }
  void onSubmitSchoolDetails() async {
    if (validateSchoolDetails()) {
      // ✅ Validation passed — now call API
      await submitSchoolDetailsApi();
    } else {
      debugPrint("❌ Validation failed — check entered details.");
    }
  }



  Future<void> submitSchoolDetailsApi() async {
    if (selectedImage == null) {

      showStyledErrorSnackBar("Please select a school image.");
      return;
    }

    try {
      // 🧾 Prepare fields
      final fields = {
        "school_name": schoolNameTextController.text.trim(),
        "school_phone_number": phoneNumberTextController.text.trim(),
        "school_email": emailAddressTextController.text.trim(),
        "school_address": schoolAddressTextController.text.trim(),
      };

      final files = [selectedImage!.path];
      final fileKeyNames = ["school_image"];
      final fileNames = [selectedImage!.path.split('/').last];

      // 🌐 API Call
      final result = await apiService.performMultipartRequest(

        endpoint:  "/api/school-details",
        method: "POST",
        fields: fields,
        files: files,
        fileKeyNames: fileKeyNames,
        fileNames: fileNames,
        successFromJson: (data) => SchoolDetailsResponseModel.fromJson(data),
        errorFromJson: (data) => SchoolDetailsResponseModel.fromJson(data),
      );

      // ✅ Response Handling

      if (result.code == "Success" &&
          result.data?.recruiter?.isSchoolDetailsCompleted == true) {
        // CustomSnackBarWidget.showSuccess(
        //   result.message ?? "Profile submitted successfully!",
        // );



        // 🔐 Save completion flag
        await  sharedPreferencesHelper.setIsProfileCompleted(isCompleted: true);


        // 🔑 Fetch stored token
        final token = await sharedPreferencesHelper.getAccessToken() ?? "No token found";


        // 🧠 Debug log all details
        debugPrint("✅ SCHOOL PROFILE SUCCESS ✅");
        debugPrint("Token: $token");
        debugPrint("Profile ID: ${result.data?.profileId}");
        debugPrint("Recruiter ID: ${result.data?.recruiter?.recruiterId}");
        debugPrint("isSchoolDetailsCompleted: ${result.data?.recruiter?.isSchoolDetailsCompleted}");
        debugPrint("Message: ${result.message}");

            // await Get.dialog(
            //   AppCustomFreeSubscriptionWidget(),
            //   barrierDismissible: true,
            // );
          // 🧭 Navigate to Dashboard


        await sharedPreferencesHelper.setShowProfileSuccessPopup(true);

        Get.offAllNamed(AppRoutes.dashBoardScreen);
      } else {
        showStyledErrorSnackBar(result.message ?? "Something went wrong.");
        // CustomSnackBarWidget.showError(result.message ?? "Something went wrong.");
        debugPrint("❌ API Failed: ${result.message}");
      }
    } on NoInternetException {

      showStyledErrorSnackBar("Please check your internet connection");
    } on ApiException catch (e) {
      showStyledErrorSnackBar(e.message);
    } catch (e) {
      // showStyledErrorSnackBar("Error: $e");
      debugPrint("⚠️ Exception in submitSchoolDetailsApi: $e");
    }
  }






  void editProfilePicture(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              AppStrings.editProfilePicture,
              style: TextStyle(
                fontFamily: AppFonts.urbanist,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.camera_alt, color: AppColors.primary),
              title: Text(
                AppStrings.takePhoto,
                style: TextStyle(
                  fontFamily: AppFonts.urbanist,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                Get.back();
                getImageFromGalley(source: ImageSource.camera);
              },
            ),
            Divider(height: 1, color: Colors.grey[300]),
            ListTile(
              leading: Icon(Icons.photo_library, color: AppColors.primary),
              title: Text(
                AppStrings.chooseFromYourGallery,
                style: TextStyle(
                  fontFamily: AppFonts.urbanist,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                Get.back();
                getImageFromGalley(source: ImageSource.gallery);
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Future getImageFromGalley({required source}) async {
    final pickedFile = await imagePicker.pickImage(
      source: source,
      imageQuality: 80,
    );
    if (pickedFile != null) {
      var path = pickedFile.path;
      selectedImage = File(pickedFile.path);
      selectedImagePath = path;
    } else {}
    update();
    return pickedFile;
  }
}
