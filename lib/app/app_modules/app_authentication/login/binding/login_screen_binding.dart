import '../../../../app_exports/app_exports.dart';

class LoginScreenBinding extends Bindings {
  @override
  void dependencies() {
    return Get.lazyPut(() => LoginScreenController());
  }
}
