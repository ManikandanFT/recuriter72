class ApiConstants {


  // static String baseUrl = "https://carri-stereobatic-manageably.ngrok-free.dev";
  //static String baseUrl = "https://38ee733cf2ad.ngrok-free.app";

  static String baseUrl = "https://hireezee.co.in";

  //static String baseUrl = "http://192.168.29.163:8000";
  // static String baseUrl = "https://lloyd-exempt-improving-preservation.trycloudflare.com";

  static String sendotpapiEndpont = "/api/recruiter-send-otp";
  static String onResendTapEndpont = "/api/recruiter-resend-otp";
  static String verifyOtpApiEndpoint = "/api/recruiter-verify-otp";
  static String subjectdropdownEndpoint = '/api/job-categories';
  static String workTypedropdownEndpoint = '/api/admin/work-type';
  static String compartmentLevelsdropdownEndpoint = '/api/admin/compartment-levels';
  static String educationQualificationLevelsdropdownEndpoint = '/api/admin/education-qualification-list';
  static String postjobEndpoint = '/api/recruiter-job-post';
  static String logOutEndpoint =  "/api/recruiter-logout";
  static String SchoolDetailsEndpoint = '/api/school-details';
  static String HomeScreenEndpoint = '/api/stages-counts-active-job-post-list';
  static String filterJobsApi = '/api/filter-jobs?jobStatus=active';
  static String seeAllActiveJobsApi = '/api/stages-counts-active-job-post-list';
  static String recruiterJobPostByIdEndpoint = '/api/recruiter-job-post-by-id';
  static String repostJobEndpoint = '/api/repost-jobs';
  static String viewapplicationsEndpoint = '/api/stages-counts-active-job-post-list';
  static String jobFilterStagesApplications = '/api/job-filter-stages-applications';
  static String subscriptionDetails = "/api/recruiter-subscription-details";
  static String subscriptionInformation =  "/api/admin-subscription-information";
  static String subscriptionSummary = "/api/recruiter-subscription-upgrade-summary/4";
  static String notification =  "/api/recruiter-notification";
  static String notificationMarkRead =  "/api/recruiter/notifications/mark-read";
  static String sendFcmTokenToBackEnd = '/api/save-fcm-token';
  static String demoVideoApi ='/api/job-recruiter-demo-class?application_id=138';
  static String recruiterBannersEndpoint = '/api/recruiter-banners';

  // Terms & Conditions
  static String recruiterTermsConditionsEndpoint = '/api/admin/recruiter-terms-conditions';
  static String recruiterAcceptTermsEndpoint = '/api/recruiter-accept-terms-condition';

  // Privacy Policy
  static String recruiterPrivacyPolicyEndpoint = '/api/admin/recruiter-privacy-policy';
}
