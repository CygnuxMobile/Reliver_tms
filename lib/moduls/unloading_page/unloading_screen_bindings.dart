import 'package:get/get.dart';
import 'package:reliver_tms/moduls/unloading_page/unloading_screen_controller.dart';

class UnloadingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UnloadingScreenController>(() => UnloadingScreenController());
  }
}
