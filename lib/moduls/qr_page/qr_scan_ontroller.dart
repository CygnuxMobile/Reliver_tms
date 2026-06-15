import 'dart:developer';
import 'package:get/get.dart';
import 'package:reliver_tms/moduls/drs_page/drs_controller.dart';
import 'package:reliver_tms/moduls/home_page/dash_board_screen.dart';
import 'package:reliver_tms/moduls/stock_update_page/stock_update_controller.dart';
import '../manifest_page/manifest_controller.dart';


class QrScanController extends GetxController {
  final ManifestController _manifestCtrl = Get.find<ManifestController>();
  final StockUpdateController _stockUpdateCtrl = Get.put(StockUpdateController());
  final DRSController _drsCtrl = Get.put(DRSController());

  //
  // late MobileScannerController mobileScannerController = MobileScannerController(
  //   detectionSpeed: DetectionSpeed.noDuplicates,
  // );

  // void scanBarcode(Barcode barcode) async {
  //   try {
  //     if (barcode.rawValue != null) {
  //       final qrCode = barcode.rawValue!.trim();
  //       // Assuming dashBordMenuEnum is defined somewhere in your code
  //       if (dashBordMenuEnum == DashBordMenuEnum.manifest) {
  //         _manifestCtrl.checkScanResult(Get.context!, qrCode);
  //       } else if (dashBordMenuEnum == DashBordMenuEnum.stockUpdate) {
  //         _stockUpdateCtrl.StockUpdatecheckScan(Get.context!, qrCode, true);
  //       } else if (dashBordMenuEnum == DashBordMenuEnum.drsList) {
  //         _drsCtrl.drsListScan(Get.context!, qrCode, true);
  //       } else {
  //         _drsCtrl.drsUpdateScan(Get.context!, qrCode, true);
  //       }
  //       update();
  //     }
  //   } catch (e) {
  //     log('Error scanning barcode: $e');
  //   }
  // }
}