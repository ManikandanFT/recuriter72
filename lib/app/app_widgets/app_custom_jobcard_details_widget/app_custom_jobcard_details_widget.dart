
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_exports/app_exports.dart';
import '../../app_utils/app_icons/app_icons.dart';

class JobDetailCardWidget extends StatelessWidget {
  final String schoolName;
  final String jobTitle;
  final String logoImage;
  final List<String> tags;
  final String requiredExperience;
  final String compartmentLevel;
  final String qualification;
  final String expectedSalary;
  final String location;
  final String postedDateText;

  const JobDetailCardWidget({
    super.key,
    required this.schoolName,
    required this.jobTitle,
    required this.logoImage,
    required this.tags,
    required this.requiredExperience,
    required this.compartmentLevel,
    required this.qualification,
    required this.expectedSalary,
    required this.location,
    required this.postedDateText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// School Logo
          /// School Logo
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.grey[200],
            backgroundImage: logoImage.startsWith('http')
                ? NetworkImage(logoImage)
                : AssetImage(logoImage) as ImageProvider,
            onBackgroundImageError: (_, __) {},
            child: logoImage.isEmpty
                ? Icon(Icons.school, size: 35, color: Colors.grey)
                : null,
          ),

          const SizedBox(height: 10),

          /// School Name
          AppCustomTextWidget(
            text: schoolName,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.text,
          ),
          const SizedBox(height: 6),

          /// Job Title
          AppCustomTextWidget(
            text: jobTitle,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.heading,
          ),
          const SizedBox(height: 12),

          /// Tags (like Full Time, Science)
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: tags.map((t) => _buildTag(t)).toList(),
          ),

          const SizedBox(height: 20),
          Divider(color: AppColors.border, thickness: 1),
          const SizedBox(height: 20),

          /// Job Summary Section
          Align(
            alignment: Alignment.centerLeft,
            child: const AppCustomTextWidget(
              text: AppStrings.jobsummary,
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: AppColors.heading,
            ),
          ),
          const SizedBox(height: 16),

          _buildJobDetailItem(
            icon: AppIcons.jobIcon,
            title: AppStrings.requiredexperience,
            value: requiredExperience,
          ),
          const SizedBox(height: 12),

          _buildJobDetailItem(
            icon: AppIcons.personIcon,
            title: AppStrings.compartmentlevel,
            value: compartmentLevel,
          ),
          const SizedBox(height: 12),

          _buildJobDetailItem(
            icon: AppIcons.educationIcon,
            title: AppStrings.educationqualification,
            value: qualification,
          ),
          const SizedBox(height: 12),

          _buildJobDetailItem(
            icon: AppIcons.ruppesIcon,
            title: AppStrings.expectedsalary,
            value: expectedSalary,
          ),
          const SizedBox(height: 12),

          _buildJobDetailItem(
            icon: AppIcons.locationIcon,
            title: AppStrings.locationjobdetail,
            value: location,
          ),
          const SizedBox(height: 20),

          AppCustomTextWidget(
            text: postedDateText,
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: AppColors.text,
          ),
        ],
      ),
    );
  }

  /// Tag Widget
  Widget _buildTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.text),
        color: AppColors.lightgrey,
      ),
      child: AppCustomTextWidget(
        text: label,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.text,
      ),
    );
  }

  /// Reusable Detail Item
  Widget _buildJobDetailItem({
    required String icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.green.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(10),
          child: Image.asset(
            icon,
            height: 22,
            width: 22,
            color: AppColors.green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppCustomTextWidget(
                text: title,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColors.text,
              ),
              const SizedBox(height: 4),
              AppCustomTextWidget(
                text: value,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGreyColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
