// ignore_for_file: prefer_interpolation_to_compose_strings
import 'dart:async';
import 'package:flutter_blue_classic/flutter_blue_classic.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reliver_tms/widgets/custom_loader.dart';
import 'package:reliver_tms/widgets/tms_button.dart';
import 'package:reliver_tms/widgets/tost.dart';
import 'package:reliver_tms/widgets/tms_normaltext.dart';

import 'package:reliver_tms/utils/pref.dart';
import '../../model/docket_model/docket.dart';
import '../../model/docket_model/docket_credential.dart';
import '../../utils/tmsapi_method.dart';
import '../../utils/tmsapp_api.dart';
import '../home_page/dash_board_controller.dart';
import 'package:reliver_tms/model/docket_model/get_BcSerial_details_response/get_bcSerial_details_response.dart';

enum DataStatus { loading, completed, error }

enum PrintStatus { none, all, single }

enum PrinterEnum { gcn, quickDocket }

class DocketController extends GetxController {
  DashBoardController dashCtrl = Get.find<DashBoardController>();
  String docketNumbers = Get.arguments ?? '';
  MethodChannel channel = MethodChannel("tms.com/method");
  Rx<DataStatus> dataStatus = DataStatus.loading.obs;
  TextEditingController docketNumber = TextEditingController();
  TextEditingController formPackageNumber = TextEditingController();
  TextEditingController toPackageNumber = TextEditingController();
  TextEditingController pagesNumber = TextEditingController();
  FocusNode barCodeNode = FocusNode();
  PrintStatus printStatus = PrintStatus.none;
  BluetoothAdapterState adapterState = BluetoothAdapterState.unknown;
  late StreamSubscription<BluetoothAdapterState> adapterStateSubscription;
  BluetoothConnection? bluetoothConnection;
  StreamSubscription? scanSubscription;
  bool isConnecting = false;
  RxBool isBarcode = true.obs;
  late StreamSubscription isScanningSubscription = Stream.empty().listen((_) {});
  dynamic animationController;

  Rx<BluetoothDevice?> connectedDevice = Rx<BluetoothDevice?>(null);
  Rx<String> connectedDeviceId = Rx<String>('');
  Rx<bool> isScanning = Rx<bool>(false);
  Rx<bool> isDeviceConnected = Rx<bool>(false);
  Rx<Color> bluetoothIconColor = Rx<Color>(Colors.red);
  Rx<BluetoothDevice?> connectingDevice = Rx<BluetoothDevice?>(null);
  RxSet<BluetoothDevice> scanResults = <BluetoothDevice>{}.obs;
  Rx<FlutterBlueClassic> flutterBlueClassicPlugin = FlutterBlueClassic(usesFineLocation: true).obs;
  StreamSubscription? scanningStateSubscription;

  List<String> prnList = [];
  RxBool IsScan = false.obs;
  RxInt printCount = 0.obs;

  ///DocketDetail List
  RxList<DocketInfo> docketData = <DocketInfo>[].obs;
  RxList<BcSerialDatum> bcSerialDataList = <BcSerialDatum>[].obs;
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    // autoConnect();
  }

  Future<void> autoConnect() async {
    String lastAddress = Pref().getLastConnectedBluetoothAddress();
    if (lastAddress.isNotEmpty) {
      bool isOn = await flutterBlueClassicPlugin.value.isEnabled;
      if (isOn) {
        try {
          // Check bonded devices first
          List<BluetoothDevice>? devices = await flutterBlueClassicPlugin.value.bondedDevices;
          BluetoothDevice? targetDevice;
          if (devices != null) {
            for (var device in devices) {
              if (device.address == lastAddress) {
                targetDevice = device;
                // Add to scan results so it's visible in the list immediately
                scanResults.add(device);
                break;
              }
            }
          }

          if (targetDevice != null) {
            onConnectPressed(targetDevice);
          }
        } catch (e) {
          // Silent fail for auto-connect
        }
      }
    }
  }

  Future<void> onScanPressed() async {
    if (connectedDeviceId.isEmpty) {
      scanResults.clear();

      try {
        flutterBlueClassicPlugin.value.startScan();
        animationController?.repeat();
        Timer(const Duration(seconds: 10), () async {
          try {
            flutterBlueClassicPlugin.value.stopScan();
            animationController?.stop();
            animationController?.reset();
          } catch (e) {}
        });
      } catch (e) {}
    }
  }

  Future<void> onStopPressed() async {
    try {
      flutterBlueClassicPlugin.value.stopScan();
    } catch (e) {}
  }

  Future<bool> requestBluetoothPermissions() async {
    if (await Permission.bluetoothScan.isGranted && await Permission.bluetoothConnect.isGranted) {
      return true;
    }

    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ].request();

    return statuses[Permission.bluetoothScan]?.isGranted == true && statuses[Permission.bluetoothConnect]?.isGranted == true;
  }

  Future<void> onConnectPressed(BluetoothDevice device) async {
    connectingDevice.value = device;

    try {
      bluetoothConnection = await flutterBlueClassicPlugin.value.connect(device.address);
      connectedDevice.value = device;
      connectingDevice.value = null;

      connectedDeviceId.value = device.address;
      bluetoothIconColor.value = Colors.green;
      
      // Save the connected address for auto-connect
      await Pref().saveLastConnectedBluetoothAddress(val: device.address);
    } catch (e) {
      connectingDevice.value = null;
    }
  }

  Future<void> onDisconnectPressed(BluetoothDevice device) async {
    if (bluetoothConnection != null) {
      bluetoothConnection!.dispose();
      connectedDevice.value = null;
      bluetoothConnection = null;
      connectedDeviceId.value = "";
      bluetoothIconColor.value = Colors.red;

      // Clear the saved address on manual disconnect
      await Pref().saveLastConnectedBluetoothAddress(val: "");

      onScanPressed();
    }
  }

  Future<void> sendPrintData({required String data, required int totalCount}) async {
    if (bluetoothConnection == null) {
      TmsToast.msg("Bluetooth connection is not established.");
      IsScan.value = false;
      return;
    }

    try {
      if (IsScan.isFalse) IsScan.value = true;

      bluetoothConnection?.writeString(data);
      printCount++;

      if (printCount.value >= totalCount) {
        IsScan.value = false;
      }

      // "Next Level" Stability: Interval delay
      // Adding a 600ms interval allows the printer to finish the previous label
      // and prevents the Bluetooth buffer from overflowing.
      await Future.delayed(const Duration(milliseconds: 600));
    } catch (e) {
      IsScan.value = false;
      TmsToast.msg("Printing error: $e");
    }
  }

  void stopPrinting() {
    IsScan.value = false;
    printCount.value = 0;
    TmsToast.msg("Printing Stopped");
  }

  Future<void> showBluetoothDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          title: TmsText(
           text: 'Bluetooth turned off',
          ),
          content: TmsText(text: 'Please enable Bluetooth to use this app.'),
          actions: <Widget>[
            TmsButton(
                text: "OK",
                onPressed: () {
                  Get.back();
                })
          ],
        );
      },
    );
  }

  /// list Store Docket Api data method
  docketApi() async {
    dataStatus(DataStatus.loading);
    AppLoader().show();
    final response = await WebService.tmsPostRequest(
      url: ApiService.getBarCodePrintByGCN,
      body: docketNoToJson(
        DocketNo(
          dockno: docketNumber.text,
        ),
      ),
    );
    AppLoader().hide();
    try {
      DocketDetail docketDetail = docketDetailFromJson(response.data);
      if (docketDetail.data.isNotEmpty) {
        docketData(docketDetail.data);
        boxNumberApi();
        dataStatus(DataStatus.completed);
        TmsToast.msg("Success");
      } else {
        dataStatus(DataStatus.error);
        TmsToast.msg("No Record Found");
      }
    } catch (err) {
      dataStatus(DataStatus.error);
    }
  }

  boxNumberApi() async {
    bcSerialDataList.clear();
    AppLoader().show();
    final response = await WebService.tmsPostRequest(
      url: ApiService.getBcSerialDetailsForPrint,
      body: docketNoToJson(
        DocketNo(
          dockno: docketNumber.text,
        ),
      ),
    );
    AppLoader().hide();
    try {
      GetBcSerialDetailsResponse getBcSerialDetailsResponse = getBcSerialDetailsResponseFromJson(response.data);
      if (getBcSerialDetailsResponse.bcSerialData.isNotEmpty) {
        bcSerialDataList.addAll(getBcSerialDetailsResponse.bcSerialData);
        TmsToast.msg("Success");
      } else {
        TmsToast.msg("No Record Found");
      }
    } catch (err) {}
  }

  String getRelivrPrintData(argumentData, subIndex) {
    int index = subIndex + 1;
    String pkgNo = index.toString().padLeft(3, '0');

    return "SIZE 72.00 mm, 50.63 mm\n"
        "GAP 3.00 mm, 0.00 mm\n"
        "SPEED 4.0\n"
        "DENSITY 12\n"
        "SET RIBBON OFF\n"
        "DIRECTION 0,0\n"
        "REFERENCE 0,0\n"
        "OFFSET 0.00 mm\n"
        "SET PEEL OFF\n"
        "SET CUTTER OFF\n"
        "SET PARTIAL_CUTTER OFF\n"
        "SET TEAR ON\n"
        "CLS\n"
        "CODEPAGE 1252\n"
        "BARCODE 22,400,\"128M\",64,0,270,2,6,\"P${argumentData.dockno + pkgNo}\"\n"
        "TEXT 95,250,\"0\",270,8,8,\"P${argumentData.dockno + pkgNo}\"\n"
        "BARCODE 130,265,\"128M\",64,0,0,2,6,\"P${argumentData.dockno + pkgNo}\"\n"
        "TEXT 248,361,\"0\",0,10,10,\"P${argumentData.dockno + pkgNo}\"\n"
        "BARCODE 120,25,\"128M\",64,0,0,3,6,\"${argumentData.dockno}\"\n"
        "TEXT 248,95,\"0\",0,10,10,\"${argumentData.dockno}\"\n"
        "TEXT 165,167,\"0\",0,8,8,\"${argumentData.orgncd}\"\n"
        "TEXT 406,167,\"0\",0,8,8,\"${argumentData.reassigNDestcd}\"\n"
        "TEXT 330,230,\"0\",0,8,8,\"${index}/${argumentData.pkgsno.toInt()}\"\n"
        "PRINT 1,1\n";
  }

  String shortenString(String input, int maxLength) {
    if (input.length <= maxLength) {
      return input;
    } else {
      return input.substring(0, maxLength - 2) + "..";
    }
  }
}
