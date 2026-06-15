import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reliver_tms/moduls/qr_page/qr_scan_ontroller.dart';
import 'package:reliver_tms/widgets/tms_normaltext.dart';

class QrScanScreen extends StatefulWidget {
  QrScanScreen({Key? key}) : super(key: key);

  @override
  State<QrScanScreen> createState() => _QrScanScreenState();
}

class _QrScanScreenState extends State<QrScanScreen> {
  final QrScanController _ctrl = Get.find<QrScanController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Colors.black,
            ),
          ),
          title: const TmsText(
            text: 'QRScan',
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
          centerTitle: true,
          backgroundColor: const Color(0xffFAFAFA),
          elevation: 0,
        ),
        body: SizedBox()
        // QRView(
        //   hideGalleryButton: false,
        //   controller: _ctrl.mobileScannerController,
        //   onDetect: (BarcodeCapture capture) {
        //     /// The row string scanned barcode value
        //
        //
        //
        //     final String? scannedValue = capture.barcodes.first.rawValue;
        //
        //     final Uint8List? image = capture.image;
        //
        //     final Object? raw = capture.raw;
        //
        //     final List<Barcode> barcodes = capture.barcodes;
        //   },
        //   validator: (value) {
        //     if (value.barcodes.isEmpty) {
        //       return false;
        //     }
        //     if (!(value.barcodes.first.rawValue?.contains('flutter.dev') ??
        //         false)) {
        //       return false;
        //     }
        //     return true;
        //   }, key: null,
        // ),
      ),
    );
  }
}
