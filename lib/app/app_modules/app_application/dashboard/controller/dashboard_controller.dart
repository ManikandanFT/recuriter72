import 'package:flutter/material.dart';
import '../../../../app_exports/app_exports.dart';
import '../../posts_screen/controller/posts_screen_controller.dart';


class DashboardController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  var selectedIndex = 0.obs;
  var selectedTab = 0.obs;


  @override
  void onInit() {
    super.onInit();

    Get.put(HomeScreenController());

    tabController = TabController(length: 4, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        selectedIndex.value = tabController.index;
      }
    });

    final args = Get.arguments;
    if (args != null) {
      if (args['selectedTab'] != null) {
        int tabToOpen = args['selectedTab']!;
        tabController.animateTo(tabToOpen);
        selectedIndex.value = tabToOpen;
      }

      if (args['postInnerTab'] != null && args['selectedTab'] == 2) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final postsController = Get.find<PostsScreenController>();
          postsController.changeTab(args['postInnerTab']); // ✅ safe now
        });
      }
    }


  }


  void changeTab({required int index}) {

    selectedIndex.value = index;
    tabController.animateTo(index);

    if (index == 0) {
      final homeController = Get.find<HomeScreenController>();
      homeController.loadAllData();
    }
  }

  Widget appNavigationItem({
    required String icon,
    required String label,
    required int index,
  }) {
    return Obx(() {
      bool isSelected = selectedIndex.value == index;
      return InkWell(
        onTap: () => changeTab(index: index),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: Column(
          children: [
            const SizedBox(height: 10),
            index == 3
                ? Transform.translate(
                    offset: const Offset(-2, 0), // shift 2 pixels left
                    child: Image.asset(
                      icon,
                      height: 20,
                      width: 20,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.text,
                    ),
                  )
                : Image.asset(
                    icon,
                    height: 20,
                    width: 20,
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.text,
                  ),
            const SizedBox(height: 0.5),
            AppCustomTextWidget(
              text: label,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? AppColors.primary : AppColors.text,
            ),
          ],
        ),
      );
    });
  }
}
