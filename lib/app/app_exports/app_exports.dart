// =======================
// Flutter & GetX
// =======================
export 'package:flutter/material.dart' show Scaffold, AppBar, Text, Icon;
export 'package:flutter/cupertino.dart' show CupertinoButton, CupertinoIcons;
export 'package:flutter/cupertino.dart';
export 'package:get/get.dart';
export 'package:file_picker/file_picker.dart';
export 'package:flutter/gestures.dart';
export 'package:device_info_plus/device_info_plus.dart';
export 'package:razorpay_flutter/razorpay_flutter.dart';
export 'package:firebase_core/firebase_core.dart';
export 'package:firebase_messaging/firebase_messaging.dart';







// =======================
// Repositories
// =======================
export 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/manage_subscription_plan_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/school_details_get_response_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/subscription_plans_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/upgrade_subscription_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/local/sharedPreferences_helper.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/log_out_response_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/notification_response_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/home_screen_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/StageResponse.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/applicant_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/job_category_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/search_job_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/send_otp_response_model.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/terms_conditions_model.dart';



// =======================
// Utilities
// =======================
export 'package:talent_force_recruiter/app/app_utils/app_fonts/app_fonts.dart';
export 'package:talent_force_recruiter/app/app_utils/app_screenUtil/app_screenUtil.dart';
export 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
export 'package:talent_force_recruiter/app/app_utils/app_strings/app_strings.dart';
export 'package:talent_force_recruiter/app/app_utils/app_images/app_images.dart';
export 'package:talent_force_recruiter/app/app_routes/app_routes/app_routes.dart';
export 'package:talent_force_recruiter/app/app_utils/app_validations/app_validations.dart';
export 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';
export 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
export 'package:talent_force_recruiter/app/app_utils/app_regex/auto_cap_formatter.dart';
export 'package:talent_force_recruiter/app/app_utils/screen_capture_protection/screen_capture_protection_service.dart';




// =======================
// Authentication Views
// =======================
export 'package:talent_force_recruiter/app/app_modules/app_authentication/login/view/login_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/splash_screen/view/splash_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/signup_screen/view/signup_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/otp_verification_screen/view/otp_verification_view.dart';

// =======================
// Application Views
// =======================
export 'package:talent_force_recruiter/app/app_modules/app_application/fill_your_profile_screen/view/fill_your_profile_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicants_screen/view/applicants_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/dashboard/view/dashboard_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/home_screen/view/home_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/posts_screen/view/posts_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/search_job_post_screen/view/search_job_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/see_all_screen/view/see_all_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/post_job/view/post_job_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/job_details/view/job_details_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/view/applicant_information_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/help_center_screen/view/help_center_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/view/all_applicants_detail_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/view/interview_detail_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/view/not_selected_detail_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/view/selected_detail_view.dart';
export  'package:talent_force_recruiter/app/app_modules/app_application/about_screen/view/about_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/notification/notification_screen/views/notification_screen_views.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/privacy_policy_screen/view/privacy_policy_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/view/profile_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/view/recommendation_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/refund_and_cancellation_policy_screen/view/refund_and_cancellation_policy_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/terms_and_conditions_screen/view/terms_and_conditions_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/view/requesttoApply_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/pdf_viewer_screen/view/pdf_viewer_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/demo_introduction_screen/view/demo_introduction_screen_view.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/view/subscription_plans_view.dart';










// =======================
// Controllers
// =======================
export 'package:talent_force_recruiter/app/app_modules/app_authentication/login/controller/login_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/splash_screen/controller/splash_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/signup_screen/controller/signup_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/otp_verification_screen/controller/otp_verification_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/see_all_screen/controller/see_all_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/post_job/controller/post_job_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/job_details/controller/job_details_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/controller/applicant_information_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/controller/all_applicants_detail_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/controller/interview_detail_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/controller/not_selected_detail_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/controller/selected_detail_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/controller/profile_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/help_center_screen/controller/help_center_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/search_job_post_screen/controller/search_job_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/home_screen/controller/home_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/controller/recommendation_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/pdf_viewer_screen/controller/pdf_viewer_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/demo_introduction_screen/controller/demo_introduction_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/subscription/manage_subscription/controller/manage_subscription_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/subscription/renew_subscription/controller/renew_subscription_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/controller/PaymentController.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/subscription/upgrade_subscription/controller/upgrade_subscription_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/notification/notification_screen/controllers/notification_screen_controllers.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/refund_and_cancellation_policy_screen/controller/refund_and_cancellation_policy_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/terms_and_conditions_screen/controller/terms_and_conditions_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/about_screen/controller/about_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/demo_video_screen/controller/demo_video_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/view_profile_screen/controller/view_profile_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicants_screen/controller/applicants_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/dashboard/controller/dashboard_controller.dart';
export  'package:talent_force_recruiter/app/app_modules/app_application/posts_screen/controller/posts_screen_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/fill_your_profile_screen/controller/fill_your_profile_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/privacy_policy_screen/controller/privacy_policy_controller.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/repost_job_screen/controller/repost_job_controller.dart';
export 'package:talent_force_recruiter/app/app_repositories/model/school_details_put_response_model.dart';




// =======================
// Bindings
// =======================
export 'package:talent_force_recruiter/app/app_modules/app_authentication/login/binding/login_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/splash_screen/binding/splash_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/signup_screen/binding/signup_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_authentication/otp_verification_screen/binding/otp_verification_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/fill_your_profile_screen/binding/fill_your_profile_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicants_screen/binding/applicants_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/dashboard/binding/dashboard_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/home_screen/binding/home_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/posts_screen/binding/posts_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/binding/profile_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/see_all_screen/binding/see_all_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/search_job_post_screen/binding/search_job_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/post_job/binding/post_job_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/binding/applicant_information_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/help_center_screen/binding/help_center_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/binding/all_applicants_detail_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/binding/interview_detail_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/binding/not_selected_detail_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/applicant_information/binding/selected_detail_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/binding/recommendation_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/about_screen/binding/about_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/notification/notification_screen/bindings/notification_screen_bindings.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/privacy_policy_screen/binding/privacy_policy_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/refund_and_cancellation_policy_screen/binding/refund_and_cancellation_policy_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/terms_and_conditions_screen/binding/terms_and_conditions_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/job_details/binding/job_details_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/binding/requesttoapply_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/pdf_viewer_screen/binding/pdf_viewer_screen_binding.dart';
export 'package:talent_force_recruiter/app/app_modules/app_application/demo_introduction_screen/binding/demo_introduction_screen_binding.dart';




// =======================
// Custom Widgets
// =======================
export 'package:talent_force_recruiter/app/app_widgets/app_custom_alertBox_widget/app_custom_alertBox_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_appBar_widget/app_custom_appBar_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_applicantCard_widget/app_custom_applicantCard_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_button_widget/app_custom_button_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_schoolCard_widget/app_custom_schoolCard_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_searchBar_widget/app_custom_searchBar_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_text_widget/app_custom_text_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_textfield_widget/app_custom_textfield_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_dropDown_widget/app_custom_dropDown_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_logout_widget/app_custom_logout_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_network_widget/app_custom_network_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_noData_widget/app_custom_noData_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_error_widget/app_custom_error_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_jobcard_details_widget/app_custom_jobcard_details_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_subscription_widget/app_custom_free_subscription_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_loader_widget/app_custom_loader_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_premiumPlan_dailog_widget/app_custom_premiumPlan_widget.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_subscription_widget/app_custom_subscription_card.dart';
export 'package:talent_force_recruiter/app/app_widgets/app_custom_terms_conditions_popup/app_custom_terms_conditions_popup.dart';


// =======================
// External Packages
// =======================
export 'package:connectivity_plus/connectivity_plus.dart';
//export 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'; as picker;

