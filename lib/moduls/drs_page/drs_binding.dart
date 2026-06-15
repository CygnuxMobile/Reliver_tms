import 'package:get/get.dart';
import 'package:reliver_tms/moduls/drs_page/drs_controller.dart';


class DRSBinding extends Bindings {


  @override
  void dependencies() {
    Get.lazyPut<DRSController>(() => DRSController());
  }
}
