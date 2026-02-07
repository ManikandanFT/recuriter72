import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class AppCustomErrorWidget extends StatelessWidget {
  final RxString errorMsg; // reactive error message

  const AppCustomErrorWidget({super.key, required this.errorMsg});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return errorMsg.value.isNotEmpty
          ? Align(
              alignment: Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(top: 5),
                child: Text(
                  errorMsg.value,
                  style: TextStyle(
                    color: AppColors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                    fontFamily: AppFonts.urbanist,
                  ),
                ),
              ),
            )
          : const SizedBox.shrink();
    });
  }
}
