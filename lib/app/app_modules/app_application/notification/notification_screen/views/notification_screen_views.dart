
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/notification/notification_screen/controllers/notification_screen_controllers.dart';
import 'package:talent_force_recruiter/app/app_widgets/app_custom_appBar_widget/app_custom_appBar_widget.dart';
import 'package:talent_force_recruiter/app/app_widgets/app_custom_text_widget/app_custom_text_widget.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppCustomAppbarWidget(
        title: AppStrings.notifications,
        showBackButton: true,
        onBackTap: Get.back,
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.notifications.isEmpty) {
            return const Center(child:
            //Text("No Notifications")
            AppCustomTextWidget(
                text: "No Notifications",
                fontSize:16,
                fontWeight:FontWeight.w600
            )
            );
          }

          return ListView.builder(
            controller: controller.scrollController,
            physics: const BouncingScrollPhysics(),
            itemCount: controller.notifications.length +
                (controller.isPaginationLoading.value ? 1 : 0),
            itemBuilder: (context, index) {
              // 🔄 Pagination loader
              if (index == controller.notifications.length) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final item = controller.notifications[index];
              final bool isRead = item["isRead"] ?? false;

              return Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    controller.onNotificationTap(item);

                    // 1️⃣ Update UI instantly
                    item["isRead"] = true;
                    controller.notifications.refresh();

                    // 2️⃣ Call API for THIS notification only
                    controller.markSingleRead(item["id"]);
                  },

                  // onTap: () {
                  //   controller.onNotificationTap(item);
                  //   item["isRead"] = true;
                  //   controller.notifications.refresh();
                  //   controller.markAllRead();
                  // },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    width: double.infinity,
                    color: isRead
                        ? Colors.transparent
                        : AppColors.primary.withOpacity(0.1),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // TITLE ROW
                              Row(
                                children: [
                                  // 🔵 Unread dot
                                  AnimatedOpacity(
                                    duration:
                                    const Duration(milliseconds: 200),
                                    opacity: isRead ? 0 : 1,
                                    child: !isRead
                                        ? Container(
                                      margin: const EdgeInsets.only(
                                          right: 8, top: 2),
                                      width: 10,
                                      height: 10,
                                      decoration: const BoxDecoration(
                                        color: AppColors.primary,
                                        shape: BoxShape.circle,
                                      ),
                                    )
                                        :
                                    const SizedBox(width: 2),
                                  ),

                                  Expanded(
                                    child: AppCustomTextWidget(
                                      text: item['title'],
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: AppColors.black,
                                      maxLines: 2,
                                    ),
                                  ),

                                  AppCustomTextWidget(
                                    text: item['date'],
                                    fontSize: 12,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),

                              AppCustomTextWidget(
                                text: item['message'],
                                fontSize: 14,
                                color: Colors.grey,
                                fontWeight: FontWeight.w400,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),

                        // 🔽 Divider + spacing ONLY for READ items
                        AnimatedSize(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                            child: isRead
                                ? Column(
                              children: const [
                                Divider(
                                  height: 0,
                                  thickness: 1,
                                  color: Colors.black12,
                                  indent: 15,
                                  endIndent: 15,
                                ),
                                SizedBox(height: 6), // spacing
                              ],
                            )
                                : const SizedBox(
                              height: 10,
                            )

                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import 'package:talent_force_recruiter/app/app_modules/app_application/notification/notification_screen/controllers/notification_screen_controllers.dart';
// import 'package:talent_force_recruiter/app/app_widgets/app_custom_appBar_widget/app_custom_appBar_widget.dart';
// import 'package:talent_force_recruiter/app/app_widgets/app_custom_text_widget/app_custom_text_widget.dart';
// import 'package:talent_force_recruiter/app/app_repositories/firebase/firebase_service.dart';
// import 'dart:convert'; // ← Add this
//
// class NotificationView extends GetView<NotificationController> {
//   const NotificationView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//       appBar: AppCustomAppbarWidget(
//         title: AppStrings.notifications,
//         showBackButton: true,
//         onBackTap: Get.back,
//       ),
//       body: SafeArea(
//         child: Obx(() {
//           if (controller.isLoading.value) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.notifications.isEmpty) {
//             return const Center(
//               child: Text("No Notifications"),
//             );
//           }
//           return ListView.separated(
//             controller: controller.scrollController, // ✅ added
//             physics: const BouncingScrollPhysics(),
//
//             // 🔥 only +1 for loader
//             itemCount: controller.notifications.length + 1,
//
//             separatorBuilder: (context, index) => const Divider(
//               color: Colors.black12,
//               height: 10,
//               indent: 15,
//               endIndent: 15,
//             ),
//
//             itemBuilder: (context, index) {
//
//               // 🔥 BOTTOM LOADER (ONLY THIS BLOCK ADDED)
//               if (index == controller.notifications.length) {
//                 return Obx(() {
//                   if (controller.isPaginationLoading.value) {
//                     return const Padding(
//                       padding: EdgeInsets.symmetric(vertical: 16),
//                       child: Center(child: CircularProgressIndicator()),
//                     );
//                   }
//                   return const SizedBox.shrink();
//                 });
//               }
//
//               // 🔹 ORIGINAL UI (UNCHANGED)
//               final item = controller.notifications[index];
//               final bool isRead = item["isRead"] ?? false;
//
//               return InkWell(
//                 onTap: () {
//                   controller.onNotificationTap(item);
//                   // 🔥 Optional: mark as read instantly in UI
//                   item["isRead"] = true;
//                   controller.notifications.refresh();
//                 }, child: Container(
//
//               color: isRead
//               ? Colors.transparent
//                   : AppColors.primary.withOpacity(0.1),// 👈 unread bg
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           //  DOT INDICATOR
//                           if (!isRead)
//                             Container(
//                               margin: const EdgeInsets.only(top: 2, right: 8),
//                               width: 10,
//                               height: 10,
//                               decoration: const BoxDecoration(
//                                 color: AppColors.primary,
//                                 shape: BoxShape.circle,
//                               ),
//                             ),
//                           Expanded(
//                             child: AppCustomTextWidget(
//                               text: item['title'],
//                               fontWeight: FontWeight.w600,
//                               color: AppColors.black,
//                               fontSize: 16,
//                               maxLines: 10,
//                             ),
//                           ),
//                           AppCustomTextWidget(
//                             text: item['date'],
//                             fontSize: 12,
//                             color: Colors.grey,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ],
//                       ),
//
//                       const SizedBox(height: 5),
//
//                       AppCustomTextWidget(
//                         text: item['message'],
//                         fontSize: 14,
//                         color: Colors.grey,
//                         fontWeight: FontWeight.w400,
//                         maxLines: 4,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               );
//             },
//           );
//
//         }),
//       ),
//     );
//   }
// }



///OLD ONE .............
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import 'package:talent_force_recruiter/app/app_modules/app_application/notification/notification_screen/controllers/notification_screen_controllers.dart';
// import 'package:talent_force_recruiter/app/app_widgets/app_custom_appBar_widget/app_custom_appBar_widget.dart';
// import 'package:talent_force_recruiter/app/app_widgets/app_custom_text_widget/app_custom_text_widget.dart';
//
// class NotificationView extends GetView<NotificationController> {
//   const NotificationView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//       appBar: AppCustomAppbarWidget(
//         title: AppStrings.notifications,
//         showBackButton: true,
//         onBackTap: (){
//           Get.back();
//         },
//       ),
//
//       body: SafeArea(
//         child: Obx(() {
//           if (controller.isLoading.value) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.notifications.isEmpty) {
//             return const Center(
//               child: Text(
//                 "No Notifications",
//                 style: TextStyle(fontSize: 16, color: Colors.grey),
//               ),
//             );
//           }
//
//           return ListView.separated(
//             physics: const BouncingScrollPhysics(),
//             itemCount: controller.notifications.length,
//             separatorBuilder: (context, index) => const Divider(
//               color: Colors.black12,
//               height: 10,
//               indent: 15,
//               endIndent: 15,
//             ),
//             itemBuilder: (context, index) {
//               final item = controller.notifications[index];
//
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // TITLE + DATE
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                     child:AppCustomTextWidget(
//                           text: item['title'],
//                           fontWeight: FontWeight.w600,
//                           color: AppColors.black,
//                           fontSize: 16,
//                           maxLines: 10,
//                         ),
//
//                         AppCustomTextWidget(
//                           text: item['date'],
//                           fontSize: 12,
//                           color: Colors.grey,
//                           fontWeight: FontWeight.w500,
//                         ),
//
//                       ]
//                 )
//                 ]
//                     ),
//
//
//
//                     const SizedBox(height: 5),
//
//                     // MESSAGE
//                     AppCustomTextWidget(
//                       text: item['message'],
//                       fontSize: 14,
//                       color: Colors.grey,
//                       fontWeight: FontWeight.w400,
//                       maxLines: 4,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         }),
//       ),
//     );
//   }
// }
//
//
//
// //STATIC LIST OF NOTIFICATIONS
//