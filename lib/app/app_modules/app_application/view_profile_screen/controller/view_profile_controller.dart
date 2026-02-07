import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'package:image_picker/image_picker.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/school_details_get_response_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/school_details_put_response_model.dart';
import '../../../../app_utils/api_constants/api_constants.dart';


class ViewProfileController extends GetxController {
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
  var profileImageUrl = "".obs;



  File? selectedImage;

  var selectedImagePath = "";
  var selectedPdfPath = "";
  final imagePicker = ImagePicker();

  var isLoading = false.obs;
  SchoolDetailsGetResponseModel? schoolResponse;

  @override
  void onClose() {
    selectedImage = null;
    selectedImagePath = "";
    super.onClose();
  }



  // Fetch data from API
  Future<void> fetchSchoolDetails() async {
    try {
      isLoading.value = true;
      debugPrint("Fetching school details...");

      final result = await apiService.performGetRequest(
        endPoint: ApiConstants.SchoolDetailsEndpoint,
        successFromJson: (data) => SchoolDetailsGetResponseModel.fromJson(data),
        errorFromJson: (data) => SchoolDetailsGetResponseModel.fromJson(data),
      );

      if (result.code == "Success" && result.data != null && result.data!.isNotEmpty) {
        final school = result.data!.first;

        // Fill text fields
        schoolNameTextController.text = school.schoolName ?? '';
        phoneNumberTextController.text = school.schoolPhoneNumber ?? '';
        emailAddressTextController.text = school.schoolEmail ?? '';
        schoolAddressTextController.text = school.schoolAddress ?? '';

        // ❗ ALWAYS reset local selection
        selectedImage = null;
        selectedImagePath = "";
       // selectedImagePath = school.schoolImage ?? '';
        profileImageUrl.value = school.schoolImage ?? "";


        debugPrint("✅ School details fetched successfully");
        debugPrint("School name: ${school.schoolName}");
      } else {
        debugPrint("⚠️ Failed to fetch school details: ${result.message}");
      }
    } catch (e) {
      debugPrint("❌ Error fetching school details: $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }



  @override
  void onInit() {
    super.onInit();
    fetchSchoolDetails();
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
      await updateSchoolDetailsApi(); // ✅ This will now call your PUT API
      Get.toNamed(AppRoutes.dashBoardScreen);
    } else {
      debugPrint("Validation failed — please check the entered details.");
    }
  }


  Future<void> updateSchoolDetailsApi() async {
    try {
      if (schoolNameTextController.text.trim().isEmpty) {
        CustomSnackBarWidget.showError("Please enter a school name");
        return;
      }

      isLoading.value = true;

      final fields = {
        "school_name": schoolNameTextController.text.trim(),
        "school_phone_number": phoneNumberTextController.text.trim(),
        "school_email": emailAddressTextController.text.trim(),
        "school_address": schoolAddressTextController.text.trim(),


      };
      Future<File?> downloadImageToFile(String imageUrl) async {
        try {
          final httpClient = HttpClient();
          final request = await httpClient.getUrl(Uri.parse(imageUrl));
          final response = await request.close();

          final bytes = await consolidateHttpClientResponseBytes(response);
          final tempDir = await getTemporaryDirectory();
          final file = File('${tempDir.path}/old_image.jpg');

          await file.writeAsBytes(bytes);
          return file;
        } catch (e) {
          debugPrint("Error downloading image: $e");
          return null;
        }
      }

      File? imageToUpload = selectedImage;

      if (imageToUpload == null && profileImageUrl.isNotEmpty) {
        // Download old image as file
        imageToUpload = await downloadImageToFile(profileImageUrl.value);
      }

      final List<String> files = imageToUpload != null ? [imageToUpload.path] : [];
      final List<String> fileKeyNames = imageToUpload != null ? ["school_image"] : [];
      final List<String> fileNames = imageToUpload != null
          ? [imageToUpload.path.split('/').last]
          : [];


      // if (selectedImage == null && profileImageUrl.value.isNotEmpty) {
      //   fields["school_image"] = profileImageUrl.value;
      // }
      // // Only send file when user selects a new one
      // debugPrint("🖼️ Selected Image Path: $selectedImagePath");
      // debugPrint("📤 Sending fields: $fields");
      //
      // final List<String> files = selectedImage != null ? [selectedImage!.path] : [];
      // final List<String> fileKeyNames = selectedImage != null ? ["school_image"] : [];
      // final List<String> fileNames = selectedImage != null ? [selectedImage!.path.split('/').last] : [];



      final result = await apiService.performMultipartRequest(
        endpoint: ApiConstants.SchoolDetailsEndpoint,
        method: "PUT",
        fields: fields,
        files: files,
        fileKeyNames: fileKeyNames,
        fileNames: fileNames,
        successFromJson: (data) => SchoolDetailsPutResponseModel.fromJson(data),
        errorFromJson: (data) => SchoolDetailsPutResponseModel.fromJson(data),
      );

      if (result.code == "Success") {
        CustomSnackBarWidget.showSuccess(result.message ?? "Profile updated successfully!");

        // Refresh the Settings (Profile) screen
         Get.find<ProfileScreenController>().fetchSchoolDetails();
        //
        // // final profileCtrl = Get.find<ProfileScreenController>();
        // // profileCtrl.profileName.value = schoolNameTextController.text.trim();
        //
        Get.back();
      } else {
        CustomSnackBarWidget.showError(result.message ?? "Update failed.");
      }
    } catch (e) {
      CustomSnackBarWidget.showError("Error: $e");
      debugPrint("⚠️ Exception in updateSchoolDetailsApi: $e");
    } finally {
      isLoading.value = false;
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


