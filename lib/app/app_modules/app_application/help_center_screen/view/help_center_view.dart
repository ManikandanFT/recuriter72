import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/help_center_screen/controller/help_center_controller.dart';


class HelpCenterView extends GetView<HelpCenterController> {
  const HelpCenterView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HelpCenterController>(
      init: HelpCenterController(),
      builder: (helpCenterController) {
        return Scaffold(
          backgroundColor: AppColors.lightBackgroundColor,
          appBar: AppCustomAppbarWidget(
            title: AppStrings.helpCenter,
            showBackButton: true,
            onBackTap: helpCenterController.onBackIconTapAction,
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                children: helpCenterController.helpList
                    .map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: helpCenterController.buildHelpList(
                      context, item["title"]!, item["des"]!),
                ))
                    .toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}
