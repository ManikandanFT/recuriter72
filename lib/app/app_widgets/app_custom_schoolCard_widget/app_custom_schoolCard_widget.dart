import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
import '../app_custom_text_widget/app_custom_text_widget.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';


class AppCustomSchoolCardWidget extends StatelessWidget {
  final String? imageUrl;
  final String? schoolName;
  final String? date;
  final String? role;
  final String? statusText;
  final int? totalApplications;
  final int? inProgressCount;
  final VoidCallback? onTap;
  final VoidCallback? onApplicantsTap;

  const AppCustomSchoolCardWidget({
    super.key,
    this.imageUrl,
    this.schoolName,
    this.date,
    this.role,
    this.statusText,
    this.totalApplications,
    this.inProgressCount,
    this.onTap,
    this.onApplicantsTap,
  });

  Color getStatusColor() {
    switch (statusText?.toLowerCase()) {
      case 'active':
        return AppColors.primary;
      case 'closed':
        return Color(0xFFFF784B);
      case 'expired':
        return Color(0xFFFEA229);
      default:
        return Colors.grey;
    }
  }

  // ✅ Helper to make a lighter shade safely without using .withOpacity()
  Color faded(Color baseColor) {
    return Color.alphaBlend(baseColor.withAlpha(30), Colors.white);
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = getStatusColor();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColors.whiteColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🏫 School Image + Info
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: ClipOval(
                    child: (imageUrl != null && imageUrl!.isNotEmpty)
                        ? Image.network(
                            imageUrl!,
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                "assets/images/schoo_image.png",
                                width: 40,
                                height: 40,
                                fit: BoxFit.cover,
                              );
                            },
                          )
                        : Image.asset(
                            "assets/images/schoo_image.png",
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppCustomTextWidget(
                        text: schoolName ?? "Unknown School",
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        overflow: TextOverflow.visible,
                        maxLines: null,
                      ),
                      AppCustomTextWidget(
                        text: date ?? "N/A",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 🎓 Role
            if (role != null && role!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                child: AppCustomTextWidget(
                  text: role!,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  overflow: TextOverflow.visible,
                  maxLines: null, // no limit
                ),
              ),

            if (statusText != null && statusText!.isNotEmpty)
              const SizedBox(height: 2),

            // 🔵 Status Tag
            if (statusText != null && statusText!.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(left: 5, top: 10),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: faded(statusColor),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: AppCustomTextWidget(
                  text: statusText!,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: statusColor,
                ),
              ),

            if ((totalApplications != null || inProgressCount != null))
              const SizedBox(height: 10),

            // 📊 Application Stats
            if (totalApplications != null || inProgressCount != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    if (totalApplications != null)
                      Expanded(
                        child: GestureDetector(
                          onTap: onApplicantsTap,
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.border.withAlpha(30),
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                color: AppColors.border.withAlpha(120),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppCustomTextWidget(
                                  text: (totalApplications ?? 0).toString(),
                                  fontSize: 25,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.primary,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: AppCustomTextWidget(
                                    text: "Applicants",
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    if (totalApplications != null && inProgressCount != null)
                      const SizedBox(width: 10),
                    if (inProgressCount != null)
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.border.withAlpha(30),
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: AppColors.border.withAlpha(120),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppCustomTextWidget(
                                text: (inProgressCount ?? 0).toString(),
                                fontSize: 25,
                                fontWeight: FontWeight.w900,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: AppCustomTextWidget(
                                  text: "In Progress",
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
