import 'package:get/get.dart';
import 'package:reliver_tms/moduls/prq_page/prq_controller.dart';

class PrqBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PrqController>(() => PrqController());
  }
}
