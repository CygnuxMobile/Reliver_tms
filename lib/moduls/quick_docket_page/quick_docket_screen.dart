import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:info_widget/info_widget.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:reliver_tms/environments%20.dart';
import 'package:reliver_tms/moduls/quick_docket_page/quick_docket_controller.dart';
import 'package:reliver_tms/moduls/quick_docket_page/sub_widget/invoice_details.dart';
import 'package:reliver_tms/utils/tms_color.dart';
import 'package:reliver_tms/widgets/custom_dropdown_search.dart';
import 'package:reliver_tms/widgets/tms_normaltext.dart';
import 'package:reliver_tms/widgets/tms_richtext.dart';
import 'package:reliver_tms/widgets/tost.dart';
import 'package:intl/intl.dart';
import '../../utils/pref.dart';
import '../../widgets/app_size.dart';
import '../../widgets/dashboard_widgets/custom_drawer.dart';
import '../../widgets/tms_button.dart';

class QuickDocketScreen extends StatefulWidget {
  const QuickDocketScreen({super.key});

  @override
  State<QuickDocketScreen> createState() => _QuickDocketScreenState();
}

class _QuickDocketScreenState extends State<QuickDocketScreen> {
  final SizedBox _sizedBox = const SizedBox(height: 8);

  final SizedBox _sizedBox12 = const SizedBox(height: 12);

  late QuickDocketController quickDocketController;

  @override
  void initState() {
    super.initState();
    quickDocketController = Get.put(QuickDocketController());
  }

  GlobalKey<FormState> originLocationFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> destinationLocationFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> transitModeFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> billingTypeFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> contentsTypeFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> packageTypeFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> bookingTypeFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> consignorFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> noOfPkgsFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> approxWeightFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> customerFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> lengthFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> breadthFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> heightFromKey = GlobalKey<FormState>();
  GlobalKey<FormState> invoiceNoFromKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      useDefaultLoading: false,
      overlayColor: Colors.black.withOpacity(0.3),
      child: WillPopScope(
        onWillPop: () async {
          quickDocketController.ctrlClear();
          return true;
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text(
              'Quick Docket',
              style: TextStyle(color: Colors.white),
            ),
            centerTitle: true,
            backgroundColor: const Color(0xff232F34),
            elevation: 0,
            leading: IconButton(
              onPressed: () {
                Get.back();
                quickDocketController.ctrlClear();
              },
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: SizedBox(
                height: double.infinity,
                width: double.infinity,
                child: SingleChildScrollView(
                  child: Obx(() {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sizedBox12,
                        Row(
                          children: [
                            Expanded(
                              child: Form(
                                key: noOfPkgsFromKey,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: Colors.grey,
                                      width: 1,
                                    ),
                                  ),
                                  padding: const EdgeInsets.only(left: 8),
                                  width: double.infinity,
                                  child: Row(
                                    children: [
                                      Image(
                                        image: AssetImage(
                                          'assets/images/dashboardimages/Product.png',
                                        ),
                                        height: 20,
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8,
                                          ),
                                          child: TextFormField(
                                            autofocus: true,
                                            focusNode: quickDocketController
                                                .noOfPkgsFocusNode,
                                            controller: quickDocketController
                                                .noOfPackageController,
                                            inputFormatters: [
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                            ],
                                            onChanged: (value) {
                                              if (value.isNotEmpty) {
                                                int qty = int.parse(value);
                                                if (qty < 0) {
                                                  quickDocketController
                                                          .noOfPackageController
                                                          .text =
                                                      '0';
                                                } else if (qty >= 1000) {
                                                  quickDocketController
                                                          .noOfPackageController
                                                          .text =
                                                      '1000';
                                                } else {
                                                  print(value);
                                                }
                                              }
                                            },
                                            decoration: const InputDecoration(
                                              labelText: 'No. of Package',
                                              labelStyle: TextStyle(
                                                color: Colors.black,
                                              ),
                                              border: InputBorder.none,
                                            ),
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return 'Please enter No. of Package qty';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Form(
                                key: approxWeightFromKey,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: Colors.grey,
                                      width: 1,
                                    ),
                                  ),
                                  padding: const EdgeInsets.only(left: 8),
                                  width: double.infinity,
                                  child: Row(
                                    children: [
                                      Image(
                                        image: AssetImage(
                                          'assets/images/dashboardimages/Scale.png',
                                        ),
                                        height: 20,
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8,
                                          ),
                                          child: TextFormField(
                                            focusNode: quickDocketController
                                                .approxWeightFocusNode,
                                            controller: quickDocketController
                                                .approxWeightController,
                                            onChanged: (value) {
                                              if (value.isNotEmpty) {
                                                num weight = num.parse(value);
                                                if (weight < 0) {
                                                  quickDocketController
                                                          .approxWeightController
                                                          .text =
                                                      '0.0';
                                                }
                                              }
                                            },
                                            decoration: const InputDecoration(
                                              labelText: 'Approx Weight',
                                              labelStyle: TextStyle(
                                                color: Colors.black,
                                              ),
                                              border: InputBorder.none,
                                            ),
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return 'Please enter Approx Weight';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        _sizedBox12,
                        Padding(
                          padding: const EdgeInsets.only(right: 10, bottom: 10),
                          child: const TmsText(
                            text: 'Origin Location',
                            fontSize: 12,
                          ),
                        ),
                        if (Pref().getBranchCode() == 'HQTR') ...{
                          Obx(
                            () => Dropdown(
                              height: 25.0.obs,
                              image: "assets/images/dashboardimages/To.png".obs,
                              enabled: true.obs,
                              isSize: false,
                              text: Pref().getBaseLocation().isEmpty
                                  ? '  Select Location '.obs
                                  : '  ${Pref().getBaseLocation()}'.obs,
                              list: ctrl.location
                                  .map(
                                    (element) =>
                                        '${element.locCode} - ${element.locName}',
                                  )
                                  .toList(),
                              onChanged: (value) async {
                                FocusScope.of(context).unfocus();
                                await ctrl.getLocationCode(value!);
                              },
                              globalKey: originLocationFromKey,
                              validator: (value) {
                                if (Pref().getBaseLocation().isEmpty) {
                                  return 'Please Select Origin Location ';
                                }
                                return null;
                              },
                            ),
                          ),
                        } else ...{
                          Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: const Color(0xFFE9ECEF),
                            ),
                            child: Form(
                              key: originLocationFromKey,
                              child: Flexible(
                                fit: FlexFit.tight,
                                // flex: 5,
                                child: DropdownSearch(
                                  selectedItem: Pref().getBranchCode(),
                                  enabled: false,
                                  items: [Pref().getBranchCode()],
                                  dropdownDecoratorProps:
                                      DropDownDecoratorProps(
                                        dropdownSearchDecoration:
                                            InputDecoration(
                                              prefixIcon: const Icon(
                                                Icons.location_on_outlined,
                                                color: Color(0xFF023E8A),
                                                size: 25,
                                              ),
                                              border: InputBorder.none,
                                              hintText: Pref().getBranchCode(),
                                            ),
                                      ),
                                  validator: (value) {
                                    if (value == null || value == '') {
                                      return 'Please Select Origin Location ';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ),
                          ),
                        },
                        _sizedBox12,
                        Padding(
                          padding: const EdgeInsets.only(right: 10, bottom: 10),
                          child: const TmsText(
                            text: 'Destination Location',
                            fontSize: 12,
                          ),
                        ),
                        Obx(
                          () => Dropdown(
                            image: "assets/images/dashboardimages/Form.png".obs,
                            enabled: true.obs,
                            height: 25.0.obs,
                            isSize: false,
                            text: Pref().getNextLocation().isEmpty
                                ? '  Select Location '.obs
                                : '  ${Pref().getNextLocation()}'.obs,
                            list: ctrl.location
                                .map(
                                  (element) =>
                                      '${element.locCode} - ${element.locName}',
                                )
                                .toList(),
                            onChanged: (value) async {
                              Pref().saveNextLocation(
                                val: await quickDocketController
                                    .getLocationCode(value!),
                              );
                            },
                            globalKey: destinationLocationFromKey,
                            validator: (value) {
                              if (Pref().getBaseLocation().isEmpty) {
                                return 'Please Select Destination Location ';
                              }
                              return null;
                            },
                          ),
                        ),
                        _sizedBox,
                        if (quickDocketController.transitApiStatus.value ==
                            ApiStatus.done) ...{
                          const TmsText(text: 'Transit', fontSize: 12),
                          _sizedBox,
                          Obx(
                            () => Dropdown(
                              image:
                                  "assets/images/dashboardimages/Group 68.png"
                                      .obs,
                              height: 30.0.obs,
                              enabled: true.obs,
                              isSize: false,
                              text: '  Select Transit '.obs,
                              list: quickDocketController.transitModeList
                                  .map((element) => element.codeDesc)
                                  .toList(),
                              onChanged: (value) {
                                quickDocketController.findTransitSelectId(
                                  value!,
                                );
                              },
                              globalKey: transitModeFromKey,
                              validator: (value) {
                                if (value == null || value == '') {
                                  return 'Please Select Transit';
                                }
                                return null;
                              },
                            ),
                          ),
                          _sizedBox12,
                        } else if (quickDocketController
                                .transitApiStatus
                                .value ==
                            ApiStatus.error) ...{
                          Text(
                            "Transit Type was not load please tap this button and load data.",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Center(
                            child: ElevatedButton(
                              onPressed: () {
                                quickDocketController.transitTypeApi();
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                  AppColor.blue,
                                ),
                              ),
                              child: Text(
                                "Re-load",
                                style: TextStyle(color: AppColor.white),
                              ),
                            ),
                          ),
                        } else ...{
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                color: AppColor.blue,
                              ),
                            ),
                          ),
                        },
                        const TmsText(text: 'Billing Type', fontSize: 12),
                        _sizedBox,
                        if (quickDocketController.billingTypeApiStatus.value ==
                            ApiStatus.done) ...{
                          Dropdown(
                            image:
                                'assets/images/dashboardimages/Billing Machine.png'
                                    .obs,
                            height: 30.0.obs,
                            enabled: true.obs,
                            isSize: false,
                            text: 'Select Billing Type '.obs,
                            list: quickDocketController.pyaBasList
                                .map((e) => e.codeDesc)
                                .toList(),
                            onChanged: (value) {
                              quickDocketController.billingSelectType(value!);
                              quickDocketController.custListApi(
                                context: context,
                              );
                            },
                            globalKey: billingTypeFromKey,
                            validator: (value) {
                              if (value == null || value == '') {
                                return 'Please Select  Billing Type ';
                              }
                              return null;
                            },
                          ),
                        } else if (quickDocketController
                                .billingTypeApiStatus
                                .value ==
                            ApiStatus.error) ...{
                          Text(
                            "Billing Type was not load please tap this button and load data.",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Center(
                            child: ElevatedButton(
                              onPressed: () {
                                quickDocketController.billingTypeApi();
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                  AppColor.blue,
                                ),
                              ),
                              child: Text(
                                "Re-load",
                                style: TextStyle(color: AppColor.white),
                              ),
                            ),
                          ),
                        } else ...{
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                color: AppColor.blue,
                              ),
                            ),
                          ),
                        },
                        _sizedBox12,
                        Row(
                          children: [
                            const TmsText(text: 'Billing Party', fontSize: 12),
                            Spacer(),
                            InfoWidget(
                              infoText:
                                  "To select Billing Party first select Origin Location and Billing Type",
                              iconData: Icons.help_outline,
                              infoTextStyle: TextStyle(
                                color: Color(0xff232F34),
                              ),
                              iconColor: Color(0xff232F34),
                            ),
                          ],
                        ),
                        _sizedBox,
                        Obx(
                          () => InkWell(
                            onTap: () {
                              if (quickDocketController.billingType.isEmpty &&
                                  quickDocketController
                                      .originLocation
                                      .isEmpty) {
                                TmsToast.msg(
                                  'Please select Origin Location && Billing Type ',
                                );
                              } else if (quickDocketController
                                  .billingType
                                  .isEmpty) {
                                TmsToast.msg('Please select Billing Type ');
                              } else if (quickDocketController
                                  .originLocation
                                  .isEmpty) {
                                TmsToast.msg(
                                  'Please select Origin Location Type ',
                                );
                              }
                            },
                            child: Dropdown(
                              image:
                                  'assets/images/dashboardimages/Get a Receipt.png'
                                      .obs,
                              height: 28.0.obs,
                              enabled:
                                  (quickDocketController.customerList.isNotEmpty
                                          ? true
                                          : false)
                                      .obs,
                              isSize: false,
                              text: 'Select Billing Party '.obs,
                              list: quickDocketController.customerList
                                  .map((element) => element.custnm)
                                  .toList(),
                              onChanged: (value) {
                                quickDocketController.consignorSelectName(
                                  value!,
                                );
                              },
                              globalKey: customerFromKey,
                              validator: (value) {
                                if (value == null || value == '') {
                                  return 'Please Select Billing Party ';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                        // _sizedBox12,
                        // Container(
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(5),
                        //     border: Border.all(color: Colors.grey, width: 1),
                        //   ),
                        //   padding: const EdgeInsets.only(left: 12),
                        //   width: double.infinity,
                        //   child: Row(
                        //     children: [
                        //       Image(
                        //         image: AssetImage(
                        //           'assets/images/dashboardimages/Box.png',
                        //         ),
                        //         height: 25,
                        //       ),
                        //       Expanded(
                        //         child: Padding(
                        //           padding: const EdgeInsets.only(left: 8),
                        //           child: TextFormField(
                        //             controller: quickDocketController
                        //                 .docketNoController,
                        //             decoration: const InputDecoration(
                        //               labelText: ' Docket No ',
                        //               labelStyle: TextStyle(
                        //                 color: Colors.black,
                        //               ),
                        //               border: InputBorder.none,
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // _sizedBox12,
                        // Form(
                        //   key: lengthFromKey,
                        //   child: Container(
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(5),
                        //       border: Border.all(color: Colors.grey, width: 1),
                        //     ),
                        //     padding: const EdgeInsets.only(left: 12),
                        //     width: double.infinity,
                        //     child: Row(
                        //       children: [
                        //         Image(
                        //           image: AssetImage(
                        //             'assets/images/dashboardimages/length.png',
                        //           ),
                        //           height: 25,
                        //         ),
                        //         Expanded(
                        //           child: Padding(
                        //             padding: const EdgeInsets.only(left: 8),
                        //             child: TextFormField(
                        //               controller: quickDocketController
                        //                   .lengthController,
                        //               decoration: const InputDecoration(
                        //                 labelText: 'Length',
                        //                 labelStyle: TextStyle(
                        //                   color: Colors.black,
                        //                 ),
                        //                 border: InputBorder.none,
                        //               ),
                        //               keyboardType: TextInputType.number,
                        //               validator: (value) {
                        //                 if (value!.isEmpty) {
                        //                   return 'Please enter Length';
                        //                 }
                        //                 return null;
                        //               },
                        //             ),
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        // _sizedBox12,
                        // Form(
                        //   key: breadthFromKey,
                        //   child: Container(
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(5),
                        //       border: Border.all(color: Colors.grey, width: 1),
                        //     ),
                        //     padding: const EdgeInsets.only(left: 12),
                        //     width: double.infinity,
                        //     child: Row(
                        //       children: [
                        //         Image(
                        //           image: AssetImage(
                        //             'assets/images/dashboardimages/breadth.png',
                        //           ),
                        //           height: 25,
                        //         ),
                        //         Expanded(
                        //           child: Padding(
                        //             padding: const EdgeInsets.only(left: 8),
                        //             child: TextFormField(
                        //               controller: quickDocketController
                        //                   .breadthController,
                        //               decoration: const InputDecoration(
                        //                 labelText: 'Breadth',
                        //                 labelStyle: TextStyle(
                        //                   color: Colors.black,
                        //                 ),
                        //                 border: InputBorder.none,
                        //               ),
                        //               keyboardType: TextInputType.number,
                        //               validator: (value) {
                        //                 if (value!.isEmpty) {
                        //                   return 'Please enter Breadth';
                        //                 }
                        //                 return null;
                        //               },
                        //             ),
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        // _sizedBox12,
                        // Form(
                        //   key: heightFromKey,
                        //   child: Container(
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(5),
                        //       border: Border.all(color: Colors.grey, width: 1),
                        //     ),
                        //     padding: const EdgeInsets.only(left: 12),
                        //     width: double.infinity,
                        //     child: Row(
                        //       children: [
                        //         Image(
                        //           image: AssetImage(
                        //             'assets/images/dashboardimages/height.png',
                        //           ),
                        //           height: 25,
                        //         ),
                        //         Expanded(
                        //           child: Padding(
                        //             padding: const EdgeInsets.only(left: 8),
                        //             child: TextFormField(
                        //               controller: quickDocketController
                        //                   .heightController,
                        //               decoration: const InputDecoration(
                        //                 labelText: 'Height',
                        //                 labelStyle: TextStyle(
                        //                   color: Colors.black,
                        //                 ),
                        //                 border: InputBorder.none,
                        //               ),
                        //               keyboardType: TextInputType.number,
                        //               validator: (value) {
                        //                 if (value!.isEmpty) {
                        //                   return 'Please enter Height';
                        //                 }
                        //                 return null;
                        //               },
                        //             ),
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        // _sizedBox12,
                        // const TmsText(text: 'Contents', fontSize: 12),
                        // _sizedBox,
                        // if (quickDocketController.contentsTypeApiStatus.value ==
                        //     ApiStatus.done) ...{
                        //   Dropdown(
                        //     image: 'assets/images/dashboardimages/contents.png'
                        //         .obs,
                        //     height: 25.0.obs,
                        //     enabled: true.obs,
                        //     isSize: false,
                        //     text: 'Select contents'.obs,
                        //     list: quickDocketController.contentsModeList
                        //         .map((e) => e.codeDesc)
                        //         .toList(),
                        //     onChanged: (value) {
                        //       quickDocketController.contentsSelectType(value!);
                        //     },
                        //     globalKey: contentsTypeFromKey,
                        //     validator: (value) {
                        //       if (value == null || value == '') {
                        //         return 'Please Select  Contents';
                        //       }
                        //       return null;
                        //     },
                        //   ),
                        // } else if (quickDocketController
                        //         .contentsTypeApiStatus
                        //         .value ==
                        //     ApiStatus.error) ...{
                        //   Text(
                        //     "Contents was not load please tap this button and load data.",
                        //     style: TextStyle(
                        //       fontSize: 15,
                        //       color: Colors.red,
                        //       fontWeight: FontWeight.bold,
                        //     ),
                        //     textAlign: TextAlign.center,
                        //   ),
                        //   Center(
                        //     child: ElevatedButton(
                        //       onPressed: () {
                        //         quickDocketController.contentsTypeApi();
                        //       },
                        //       style: ButtonStyle(
                        //         backgroundColor: MaterialStateProperty.all(
                        //           AppColor.blue,
                        //         ),
                        //       ),
                        //       child: Text(
                        //         "Re-load",
                        //         style: TextStyle(color: AppColor.white),
                        //       ),
                        //     ),
                        //   ),
                        // } else ...{
                        //   Center(
                        //     child: Padding(
                        //       padding: const EdgeInsets.all(8.0),
                        //       child: CircularProgressIndicator(
                        //         color: AppColor.blue,
                        //       ),
                        //     ),
                        //   ),
                        // },
                        // _sizedBox12,
                        // const TmsText(text: 'Package type', fontSize: 12),
                        // _sizedBox,
                        // if (quickDocketController
                        //         .packagingTypeApiStatus
                        //         .value ==
                        //     ApiStatus.done) ...{
                        //   Dropdown(
                        //     image: 'assets/images/dashboardimages/packagin.png'
                        //         .obs,
                        //     height: 25.0.obs,
                        //     enabled: true.obs,
                        //     isSize: false,
                        //     text: 'Select Package Type'.obs,
                        //     list: quickDocketController.PKGSModeList.map(
                        //       (e) => e.codeDesc,
                        //     ).toList(),
                        //     onChanged: (value) {
                        //       quickDocketController.packageSelectType(value!);
                        //     },
                        //     globalKey: packageTypeFromKey,
                        //     validator: (value) {
                        //       if (value == null || value == '') {
                        //         return 'Please Select Package Type';
                        //       }
                        //       return null;
                        //     },
                        //   ),
                        // } else if (quickDocketController
                        //         .packagingTypeApiStatus
                        //         .value ==
                        //     ApiStatus.error) ...{
                        //   Text(
                        //     "Package type was not load please tap this button and load data.",
                        //     style: TextStyle(
                        //       fontSize: 15,
                        //       color: Colors.red,
                        //       fontWeight: FontWeight.bold,
                        //     ),
                        //     textAlign: TextAlign.center,
                        //   ),
                        //   Center(
                        //     child: ElevatedButton(
                        //       onPressed: () {
                        //         quickDocketController.PKGSTypeApi();
                        //       },
                        //       style: ButtonStyle(
                        //         backgroundColor: MaterialStateProperty.all(
                        //           AppColor.blue,
                        //         ),
                        //       ),
                        //       child: Text(
                        //         "Re-load",
                        //         style: TextStyle(color: AppColor.white),
                        //       ),
                        //     ),
                        //   ),
                        // } else ...{
                        //   Center(
                        //     child: Padding(
                        //       padding: const EdgeInsets.all(8.0),
                        //       child: CircularProgressIndicator(
                        //         color: AppColor.blue,
                        //       ),
                        //     ),
                        //   ),
                        // },
                        // _sizedBox12,
                        // const TmsText(text: 'Booking', fontSize: 12),
                        // _sizedBox,
                        // if (quickDocketController.bookingTypeApiStatus ==
                        //     ApiStatus.done) ...{
                        //   Dropdown(
                        //     image:
                        //         'assets/images/dashboardimages/booking.png'.obs,
                        //     height: 25.0.obs,
                        //     enabled: true.obs,
                        //     isSize: false,
                        //     text: 'Select Booking'.obs,
                        //     list: quickDocketController.bookingTypeModeList
                        //         .map((e) => e.codeDesc)
                        //         .toList(),
                        //     onChanged: (value) {
                        //       quickDocketController.bookingSelectType(value!);
                        //     },
                        //     globalKey: bookingTypeFromKey,
                        //     validator: (value) {
                        //       if (value == null || value == '') {
                        //         return 'Please Select Booking';
                        //       }
                        //       return null;
                        //     },
                        //   ),
                        // } else if (quickDocketController.bookingTypeApiStatus ==
                        //     ApiStatus.error) ...{
                        //   Text(
                        //     "Booking was not load please tap this button and load data.",
                        //     style: TextStyle(
                        //       fontSize: 15,
                        //       color: Colors.red,
                        //       fontWeight: FontWeight.bold,
                        //     ),
                        //     textAlign: TextAlign.center,
                        //   ),
                        //   Center(
                        //     child: ElevatedButton(
                        //       onPressed: () {
                        //         quickDocketController.bookingTypeTypeApi();
                        //       },
                        //       style: ButtonStyle(
                        //         backgroundColor: MaterialStateProperty.all(
                        //           AppColor.blue,
                        //         ),
                        //       ),
                        //       child: Text(
                        //         "Re-load",
                        //         style: TextStyle(color: AppColor.white),
                        //       ),
                        //     ),
                        //   ),
                        // } else ...{
                        //   Center(
                        //     child: Padding(
                        //       padding: const EdgeInsets.all(8.0),
                        //       child: CircularProgressIndicator(
                        //         color: AppColor.blue,
                        //       ),
                        //     ),
                        //   ),
                        // },
                        // _sizedBox12,
                        // Container(
                        //   child: TextFormField(
                        //     controller: quickDocketController.dateController,
                        //     decoration: const InputDecoration(
                        //       labelText: ' EWayBill InvoiceDate',
                        //       labelStyle: TextStyle(color: Colors.black),
                        //       border: OutlineInputBorder(),
                        //       suffixIcon: Icon(Icons.date_range),
                        //     ),
                        //     onTap: () async {
                        //       DateTime? date = DateTime.now();
                        //       FocusScope.of(context).requestFocus(FocusNode());
                        //       date = await showDatePicker(
                        //         context: context,
                        //         initialDate: DateTime.now(),
                        //         firstDate: DateTime(1900),
                        //         lastDate: DateTime(2100),
                        //       );
                        //       quickDocketController.dateController.text =
                        //           DateFormat('yyyy-MM-dd').format(date!);
                        //     },
                        //   ),
                        // ),
                        _sizedBox12,
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: Colors.grey, width: 1),
                          ),
                          padding: const EdgeInsets.only(left: 12),
                          width: double.infinity,
                          child: Row(
                            children: [
                              Image(
                                image: AssetImage(
                                  'assets/images/dashboardimages/E Way Bill no.png',
                                ),
                                height: 25,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: TextFormField(
                                    controller: quickDocketController
                                        .eWayBillNoController,
                                    decoration: const InputDecoration(
                                      labelText: ' EWay Bill No ',
                                      labelStyle: TextStyle(
                                        color: Colors.black,
                                      ),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        _sizedBox12,
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: Colors.grey, width: 1),
                          ),
                          padding: const EdgeInsets.only(left: 12),
                          width: double.infinity,
                          child: Row(
                            children: [
                              Image(
                                image: AssetImage(
                                  'assets/images/dashboardimages/Cheque.png',
                                ),
                                height: 25,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: Form(
                                    key: invoiceNoFromKey,
                                    child: TextFormField(
                                      controller: quickDocketController
                                          .invoiceNoController,
                                      decoration: const InputDecoration(
                                        labelText: ' Invoice No ',
                                        labelStyle: TextStyle(
                                          color: Colors.black,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please enter Invoice Number';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(
              left: 8.0,
              right: 8.0,
              bottom: 6.0,
            ),
            child: TmsButton(
              text: 'Submit',
              size: Size(
                double.infinity,
                AppSize.size(context).height * 0.06,
              ),
              onPressed: () {
                quickDocketController.checkFiledValue(
                  context: context,
                  noOfPkgsFromKey: noOfPkgsFromKey,
                  approxWeightFromKey: approxWeightFromKey,
                  billingTypeFromKey: billingTypeFromKey,
                  destinationLocationFromKey: destinationLocationFromKey,
                  invoiceNoFromKey: invoiceNoFromKey,
                  originLocationFromKey: originLocationFromKey,
                  consignorFromKey: consignorFromKey,
                  transitModeFromKey: transitModeFromKey,
                  // heightFromKey: heightFromKey,
                  // breadthFromKey: breadthFromKey,
                  // lengthFromKey: lengthFromKey,
                  // bookingTypeFromKey: bookingTypeFromKey,
                  // packageTypeFromKey: packageTypeFromKey,
                  // contentsTypeFromKey: contentsTypeFromKey,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget invoiceImage() {
    return Padding(
      padding: const EdgeInsets.only(top: 18.0),
      child: Container(
        height: AppSize.size(context).height * 0.07,
        child: GridView.count(
          scrollDirection: Axis.horizontal,
          crossAxisCount: 1,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          children: List.generate(
            quickDocketController.invoiceNoImageList.length,
            (index) {
              return Stack(
                children: [
                  GestureDetector(
                    onDoubleTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Remove Image?'),
                            content: Text(
                              'Are you sure you want to remove this image?',
                            ),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    quickDocketController.invoiceNoImageList
                                        .removeAt(index);
                                  });
                                  Navigator.of(context).pop();
                                },
                                child: Text('OK'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Container(
                      width: 90,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.blueGrey, width: 1),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(09),
                        child: Image.file(
                          quickDocketController.invoiceNoImageList[index],
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget eWayBillImage() {
    return Padding(
      padding: const EdgeInsets.only(top: 18.0),
      child: Container(
        height: AppSize.size(context).height * 0.07,
        child: GridView.count(
          scrollDirection: Axis.horizontal,
          crossAxisCount: 1,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          children: List.generate(
            quickDocketController.eWayBillNoImageList.length,
            (index) {
              return Stack(
                children: [
                  GestureDetector(
                    onDoubleTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Remove Image?'),
                            content: Text(
                              'Are you sure you want to remove this image?',
                            ),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    quickDocketController.eWayBillNoImageList
                                        .removeAt(index);
                                  });
                                  Navigator.of(context).pop();
                                },
                                child: Text('OK'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Container(
                      width: 90,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.blueGrey, width: 1),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(09),
                        child: Image.file(
                          quickDocketController.eWayBillNoImageList[index],
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  InfoText() {
    return Row(
      children: [
        Image(
          image: AssetImage('assets/images/dashboardimages/Info.png'),
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: TmsText(
            textAlign: TextAlign.start,
            text:
                'Please enter correct docket no. \nIf you don’t have docket no. system will auto generate it.',
            fontSize: 10,
            color: Color(0xff232F34),
          ),
        ),
      ],
    );
  }

  customInfo({required String text}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Image(
            image: AssetImage('assets/images/dashboardimages/Info.png'),
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: TmsText(
              textAlign: TextAlign.start,
              text: text,
              fontSize: 10,
              color: Color(0xff232F34),
            ),
          ),
        ],
      ),
    );
  }
}
