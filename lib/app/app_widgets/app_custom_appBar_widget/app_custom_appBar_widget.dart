import 'package:flutter/material.dart';
import '../../app_exports/app_exports.dart';

// class AppCustomAppbarWidget extends StatelessWidget
//     implements PreferredSizeWidget {
//   final String title;
//   final bool showBackButton;
//   final VoidCallback? onBackTap;
//   final Widget? actionWidget;
//
//   const AppCustomAppbarWidget({
//     super.key,
//     required this.title,
//     this.showBackButton = false,
//     this.onBackTap,
//     this.actionWidget,
//   });
//
//   @override
//   Size get preferredSize => const Size.fromHeight(75);
//
//   //Size get preferredSize => const Size.fromHeight(kToolbarHeight);
//
//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       backgroundColor: AppColors.backgroundColor,
//       surfaceTintColor: Colors.transparent,
//       automaticallyImplyLeading: false,
//       toolbarHeight: 75,
//       leading: showBackButton
//           ? IconButton(
//               icon: const Icon(
//                 Icons.arrow_back,
//                 color: AppColors.darkGreyColor,
//                 // size: 20,
//               ),
//               onPressed: onBackTap ?? () => Get.back(),
//             )
//           : SizedBox.shrink(),
//
//       centerTitle: true,
//       title:
//       Column(
//         mainAxisAlignment: MainAxisAlignment.center, // 👈 centers vertically
//         children: [
//       AppCustomTextWidget(
//         text: title,
//         textAlign: TextAlign.center,
//         fontSize: 20,
//         fontWeight: FontWeight.bold,
//         color: AppColors.heading,
//         maxLines: 2,
//         overflow: TextOverflow.ellipsis,
//       ),
//         ],
//       ),
//
//
//
//
//       actions: showBackButton
//           ? [
//         if (actionWidget != null) actionWidget!,
//               const SizedBox(width: 10),
//             ] // same width as IconButton to balance leading
//           : null,
//     );
//
//
//   }
// }
//
//
// import 'package:flutter/material.dart';
// import '../../app_exports/app_exports.dart';

class AppCustomAppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackTap;
  final Widget? actionWidget;

  const AppCustomAppbarWidget({
    super.key,
    required this.title,
    this.showBackButton = false,
    this.onBackTap,
    this.actionWidget,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AppBar(
      backgroundColor: AppColors.backgroundColor,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      elevation: 0,
      centerTitle: false,
      titleSpacing: 0,
      toolbarHeight: kToolbarHeight + 10,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (showBackButton)
            IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.darkGreyColor),
              onPressed: onBackTap ?? () => Get.back(),
            )
          else
            const SizedBox(width: 48),

          Expanded(
            child: AppCustomTextWidget(
              text: title,
              textAlign: TextAlign.center,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.heading,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          if (actionWidget != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: actionWidget!,
            )
          else
            const SizedBox(width: 48),
        ],
      ),
    );
  }
}
