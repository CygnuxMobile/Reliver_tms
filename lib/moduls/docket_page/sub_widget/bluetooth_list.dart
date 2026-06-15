import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_classic/flutter_blue_classic.dart';
import 'package:get/get.dart';
import 'package:reliver_tms/utils/tms_color.dart';
import '../../../widgets/tms_button.dart';
import '../../../widgets/tms_normaltext.dart';
import '../docket_controller.dart';

class BluetoothScanWidget extends StatefulWidget {
  const BluetoothScanWidget({Key? key}) : super(key: key);

  @override
  State<BluetoothScanWidget> createState() => _BluetoothScanWidgetState();
}

class _BluetoothScanWidgetState extends State<BluetoothScanWidget> with SingleTickerProviderStateMixin {
  DocketController docketController = Get.find<DocketController>();

  @override
  void initState() {
    super.initState();
    initPlatformState();
    _checkConnectedDevices();

    docketController.animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    if (docketController.connectedDeviceId.isEmpty) {
      docketController.onScanPressed();
    }
  }

  Future<void> initPlatformState() async {
    try {
      docketController.adapterState = await docketController.flutterBlueClassicPlugin.value.adapterStateNow;
      docketController.adapterStateSubscription = docketController.flutterBlueClassicPlugin.value.adapterState.listen((current) {
        if (mounted) setState(() => docketController.adapterState = current);
      });
      docketController.scanSubscription = docketController.flutterBlueClassicPlugin.value.scanResults.listen((device) {
        if (mounted) setState(() => docketController.scanResults.add(device));
      });
      docketController.scanningStateSubscription = docketController.flutterBlueClassicPlugin.value.isScanning.listen((isScanning) {
        if (mounted) setState(() => docketController.isScanning.value = isScanning);
      });
    } catch (e) {
      if (kDebugMode) print(e);
    }

    if (!mounted) return;
  }

  Future<void> _checkConnectedDevices() async {
    try {
      List<BluetoothDevice>? devices = await docketController.flutterBlueClassicPlugin.value.bondedDevices;

      docketController.isDeviceConnected.value = false;
      if (devices != null) {
        for (BluetoothDevice device in devices) {
          if (device.address == docketController.connectedDeviceId) {
            docketController.isDeviceConnected.value = true;
            if (mounted) {
              docketController.bluetoothIconColor.value = Colors.green;
            }
            break;
          }
        }
      }
    } catch (e) {

    }
  }

  @override
  void dispose() {
    docketController.animationController.dispose();
    docketController.isScanningSubscription.cancel();
    super.dispose();
  }

  Widget buildScanButton() {
    return Obx(() {
      return IconButton(
        iconSize: 28,
        onPressed: docketController.connectedDeviceId.isEmpty ? (docketController.isScanning.value ? docketController.onStopPressed : docketController.onScanPressed) : null,
        icon: AnimatedBuilder(
          animation: docketController.animationController,
          builder: (_, child) {
            return Transform.rotate(
              angle: docketController.animationController.value * 2 * 3.1415926535,
              child: child,
            );
          },
          child: Icon(
            Icons.refresh,
            color: docketController.connectedDeviceId.isEmpty ? const Color(0xff232F34) : Colors.grey,
          ),
        ),
        tooltip: docketController.isScanning.value ? "Stop Scan" : "Start Scan",
      );
    });
  }

  List<Widget> _buildScanResultTiles() {
    final allDevices = {...docketController.scanResults};
    if (docketController.connectedDevice.value != null) {
      allDevices.add(docketController.connectedDevice.value!);
    }

    return allDevices
        .where((r) => r.name != null)
        .map(
          (r) => Container(
            margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: docketController.connectedDevice.value?.address == r.address ? Colors.green.withOpacity(0.5) : Colors.grey.withOpacity(0.2),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (docketController.connectedDevice.value?.address == r.address ? Colors.green : const Color(0xff232F34)).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.print_rounded,
                  color: docketController.connectedDevice.value?.address == r.address ? Colors.green : const Color(0xff232F34),
                  size: 20,
                ),
              ),
              title: TmsText(
                text: r.name ?? 'Unknown Device',
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              subtitle: TmsText(
                text: r.address,
                fontWeight: FontWeight.w500,
                fontSize: 12,
                color: AppColor.black45,
              ),
              trailing: TmsButton(
                isLoading: docketController.connectingDevice.value?.address == r.address,
                text: docketController.connectedDevice.value?.address == r.address ? 'Disconnect' : 'Connect',
                onPressed: () {
                  if (docketController.connectedDevice.value?.address == r.address) {
                    docketController.onDisconnectPressed(r);
                    docketController.isDeviceConnected.value = false;
                    docketController.onScanPressed();
                  } else {
                    docketController.onConnectPressed(r);
                    docketController.isDeviceConnected.value = true;
                  }
                },
                enabled: docketController.connectedDevice.value == null || docketController.connectedDevice.value?.address == r.address,
              ),
            ),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: const BoxDecoration(
        color: Color(0xFFF8F9FA),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Obx(() {
        return Column(
          children: [
            const SizedBox(height: 12),
            Container(
              height: 4,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
              child: Row(
                children: [
                  const Icon(Icons.bluetooth_audio, color: Color(0xff232F34), size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TmsText(
                      text: "Select Bluetooth Printer",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  buildScanButton(),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close, color: Color(0xff232F34), size: 22),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(top: 8),
                child: Column(
                  children: [
                    if (docketController.scanResults.isEmpty && docketController.connectedDeviceId.isEmpty) ...[
                      Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                docketController.isScanning.value ? Icons.bluetooth_searching : Icons.bluetooth_disabled,
                                size: 50,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 16),
                              TmsText(
                                text: docketController.isScanning.value ? 'Searching for devices...' : 'No devices found',
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                              if (!docketController.isScanning.value)
                                TextButton(
                                  onPressed: docketController.onScanPressed,
                                  child: const Text("Tap to Refresh"),
                                )
                            ],
                          ),
                        ),
                      ),
                    ] else ...[
                      Expanded(
                        child: ListView(
                          physics: const BouncingScrollPhysics(),
                          children: [
                            ..._buildScanResultTiles(),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (docketController.connectedDeviceId.isNotEmpty) {
      docketController.isScanning.value = false;
      docketController.bluetoothIconColor.value = Colors.green;
      docketController.isDeviceConnected.value = true;
    } else {
      docketController.onScanPressed();
      docketController.isDeviceConnected.value = false;
    }
  }
}
