import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../app_utils/app_colors/app_colors.dart';
import '../app_custom_text_widget/app_custom_text_widget.dart';

// class AppCustomApplicantCardWidget extends StatelessWidget {
//   final String? imageUrl;
//   final String? name;
//   final String? address;
//   final bool showRequestOption;
//   final bool isRequested;
//   final VoidCallback? onTapArrow;
//
//   const AppCustomApplicantCardWidget({
//     super.key,
//     this.imageUrl,
//     this.name,
//     this.address,
//     this.showRequestOption = false,
//     this.isRequested = false,
//     this.onTapArrow,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return
//
//       Container(
//       margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
//       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
//       decoration: BoxDecoration(
//         color: AppColors.whiteColor,
//         borderRadius: BorderRadius.circular(15),
//         border: Border.all(color: AppColors.border, width: 0.5),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 0,
//             offset: Offset(0, 1),
//           ),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           ClipOval(
//             child: imageUrl != null && imageUrl!.startsWith("http")
//                 ? Image.network(
//               imageUrl!,
//               width: 50,
//               height: 50,
//               fit: BoxFit.cover,
//               errorBuilder: (_, __, ___) {
//                 return Image.asset(
//                   AppImages.hireEzeeProfileimage,
//                   width: 50,
//                   height: 50,
//                   fit: BoxFit.cover,
//                 );
//               },
//             )
//                 : Image.asset(
//               AppImages.hireEzeeProfileimage,
//               width: 50,
//               height: 50,
//               fit: BoxFit.cover,
//             ),
//           ),
//
//           const SizedBox(width: 15),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 AppCustomTextWidget(
//                   text: name ?? "",
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.black,
//                 ),
//                 const SizedBox(height: 4),
//                 AppCustomTextWidget(
//                   text: address ?? "",
//                   fontSize: 14,
//                   fontWeight: FontWeight.w400,
//                   color: Colors.black54,
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 10),
//           showRequestOption
//               ? GestureDetector(
//             onTap: isRequested ? null : onTapArrow,
//             child: isRequested
//                 ? const AppCustomTextWidget(
//               text: "Requested",
//               color: AppColors.primary,
//               fontWeight: FontWeight.w600,
//               fontSize: 14,
//             )
//                 : const Icon(
//               Icons.arrow_forward_ios,
//               size: 18,
//               color: Colors.black38,
//             ),
//           )
//               : const Icon(
//             Icons.arrow_forward_ios,
//             size: 18,
//             color: Colors.black38,
//           ),
//         ],
//       ),
//     );
//   }
// }


class AppCustomApplicantCardWidget extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final String? address;
  final bool showRequestOption;
  final bool isRequested;
  final VoidCallback? onTapArrow;

  const AppCustomApplicantCardWidget({
    super.key,
    this.imageUrl,
    this.name,
    this.address,
    this.showRequestOption = false,
    this.isRequested = false,
    this.onTapArrow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.border, width: 0.7),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          // Profile Image
          ClipOval(
            child: (imageUrl != null && imageUrl!.startsWith("http"))
                ? Image.network(
              imageUrl!,
              width: 55,
              height: 55,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Image.asset(
                  AppImages.hireEzeeProfileimage,
                  width: 55,
                  height: 55,
                  fit: BoxFit.cover,
                );
              },
            )
                : Image.asset(
              AppImages.hireEzeeProfileimage,
              width: 55,
              height: 55,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 18),

          // Name + Address
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCustomTextWidget(
                  text: name ?? "-",
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                const SizedBox(height: 5),
                AppCustomTextWidget(
                  text: address ?? "-",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black54,
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // Right icon / Request button
          showRequestOption
              ? GestureDetector(
            onTap: isRequested ? null : onTapArrow,
            child: isRequested
                ? const AppCustomTextWidget(
              text: "Requested",
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            )
                : const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 20,
              color: Colors.black38,
            ),
          )
              : const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 20,
            color: Colors.black38,
          )
        ],
      ),
    );
  }
}

