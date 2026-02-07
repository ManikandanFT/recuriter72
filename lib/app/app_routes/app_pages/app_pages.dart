import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/about_screen/binding/about_screen_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/about_screen/view/about_screen_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/demo_video_screen/binding/demo_video_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/demo_video_screen/view/demo_video_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/help_center_screen/binding/help_center_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/help_center_screen/view/help_center_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/job_details/view/job_details_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/notification/notification_screen/bindings/notification_screen_bindings.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/notification/notification_screen/views/notification_screen_views.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/post_job/binding/post_job_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/post_job/view/post_job_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/privacy_policy_screen/binding/privacy_policy_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/privacy_policy_screen/view/privacy_policy_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/view/profile_screen_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/binding/recommendation_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/binding/requesttoapply_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/view/recommendation_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/view/requesttoApply_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/refund_and_cancellation_policy_screen/binding/refund_and_cancellation_policy_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/refund_and_cancellation_policy_screen/view/refund_and_cancellation_policy_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/manage_subscription/binding/manage_subscription_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/manage_subscription/view/manage_subscription_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/renew_subscription/binding/renew_subscription_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/renew_subscription/view/renew_subscription_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/binding/subscription_plans_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/view/subscription_plans_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/upgrade_subscription/binding/upgrade_subscription_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/upgrade_subscription/view/upgrade_subscription_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/terms_and_conditions_screen/binding/terms_and_conditions_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/terms_and_conditions_screen/view/terms_and_conditions_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/job_details/binding/job_details_binding.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/view_profile_screen/binding/view_profile_binding.dart';
import 'package:talent_force_recruiter/app/app_routes/app_routes/app_routes.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/view_profile_screen/view/view_profile_view.dart';
import '../../app_exports/app_exports.dart';
import '../../app_modules/app_application/applicant_information/binding/applicant_information_binding.dart';
import '../../app_modules/app_application/applicant_information/view/applicant_information_view.dart';
import '../../app_modules/app_application/job_details/view/job_detail_active_view.dart';
import '../../app_modules/app_application/job_details/view/job_detail_closed_view.dart';
import '../../app_modules/app_application/job_details/view/job_detail_expired_view.dart';
import '../../app_modules/app_application/job_details/view/job_details_repostview.dart';
import '../../app_modules/app_application/repost_job_screen/binding/repost_job_binding.dart';
import '../../app_modules/app_application/repost_job_screen/view/repost_job_view.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/binding/profile_screen_binding.dart';


class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.loginScreen,
      page: () => LoginScreenView(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.splashScreen,
      page: () => SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.signUpScreen,
      page: () => SignupScreenView(),
      binding: SignupScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.otpVerificationScreen,
      page: () => OtpVerificationView(),
      binding: OtpVerificationBinding(),
    ),
    GetPage(
      name: AppRoutes.fillYourProfileScreen,
      page: () => FillYourProfileView(),
      binding: FillYourProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.dashBoardScreen,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.homeScreen,
      page: () => HomeScreenView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.applicantScreen,
      page: () => ApplicantsScreenView(),
      binding: ApplicantsScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.postsScreen,
      page: () => PostsScreenView(),
      binding: PostsScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.profileScreen,
      page: () => ProfileScreenView(),
      binding: ProfileScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.searchJobScreen,
      page: () => SearchJobView(),
      binding: SearchJobBinding(),
    ),
    GetPage(
      name: AppRoutes.seeAllScreen,
      page: () => SeeAllView(),
      binding: SeeAllBinding(),
    ),
    GetPage(
      name: AppRoutes.notificationScreen,
      page: () => NotificationView(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: AppRoutes.aboutScreen,
      page: () => AboutScreenView(),
      binding: AboutScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.privacyPolicyScreen,
      page: () => PrivacyPolicyView(),
      binding: PrivacyPolicyBinding(),
    ),
    GetPage(
      name: AppRoutes.termsAndConditionsScreen,
      page: () => TermsAndConditionView(),
      binding: TermsAndConditionsBinding(),
    ),

    GetPage(
      name: AppRoutes.recommendationScreen,
      page: () => RecommendationView(),
      binding: RecommendationBinding(),
    ),
    GetPage(
      name: AppRoutes.helpCenterScreen,
      page: () => HelpCenterView(),
      binding: HelpCenterBinding(),
    ),
    GetPage(
      name: AppRoutes.refundAndCancellationPolicyScreen,
      page: () => RefundAndCancellationPolicyView(),
      binding: RefundAndCancellationPolicyBinding(),
    ),
    GetPage(
      name: AppRoutes.postjob,
      page: () => PostJobScreenView(),
      binding: postjobBinding(),
    ),
    GetPage(
      name: AppRoutes.jobdetail,
      page: () => JobDetailScreenView(),
      binding: JobDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.applicationinformation,
      page: () => ApplicantInformationview(),
      binding: ApplicantInformationBinding(),
    ),

    GetPage(
      name: AppRoutes.allApplicantsDetail,
      page: () => const AllApplicantsDetailView(),
      binding: AllApplicantsDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.interviewDetail,
      page: () => const InterviewDetailView(),
      binding: InterviewDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.selectedDetail,
      page: () => const SelectedDetailView(),
      binding: SelectedDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.notSelectedDetail,
      page: () => const NotSelectedDetailView(),
      binding: NotSelectedDetailBinding(),
    ),

    GetPage(
      name: AppRoutes.demoVideoScreen,
      page: () => DemoVideoView(),
      binding: DemoVideoBinding(),
    ),
    GetPage(
      name: AppRoutes.demoVideoScreen,
      page: () => DemoVideoView(),
      binding: DemoVideoBinding(),
    ),
    GetPage(
      name: AppRoutes.requesttoapply,
      page: () => RequesttoapplyView(),
      binding: RequesttoapplyBinding(),
    ),
    GetPage(
      name: AppRoutes.viewProfileScreen,
      page: () => ViewProfileView(),
      binding: ViewProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.repostJob,
      page: () => RepostjobScreenView(),
      binding: RepostjobScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.jobDetailActive,
      page: () => JobDetailactiveScreenView(),
      binding: JobDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.jobDetailExpired,
      page: () => JobDetailexpiredScreenView(),
      binding: JobDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.jobDetailClosed,
      page: () => JobDetailClosedScreenView(),
      binding: JobDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.jobDetailrepost,
      page: () => JobDetailScreenrepostView(),
      binding: JobDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.pdfviewer,
      page: () => PdfViewerScreenView(),
      binding: PdfViewerScreenBinding(),
    ),

    GetPage(
      name: AppRoutes.demointrocution,
      page: () => DemoIntroductionScreenView(),
      binding: DemoIntroductionScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.subscriptionPlans,
      page: () => SubscriptionDialog(),
      binding: SubscriptionBindings(),
    ),
    GetPage(
      name: AppRoutes.manageSubscriptionPlans,
      page: () => ManageSubscriptionScreen(),
      binding: ManageSubscriptionBindings(),
    ),
    GetPage(
      name: AppRoutes.upgradeSubscription,
      page: () => UpgradeSubscriptionView(),
      binding: UpgradeSubscriptionBindings(),
    ),
    GetPage(
      name: AppRoutes.renewSubscription,
      page: () => RenewSubscriptionScreen(),
      binding: RenewSubscriptionBindings(),
    ),
  ];
}
