import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:reliver_tms/app_routes.dart';
import 'package:reliver_tms/environments%20.dart';
import 'package:reliver_tms/model/quick_docket_model/billing_response.dart';
import 'package:reliver_tms/model/quick_docket_model/check_valid_docket_no_response.dart';
import 'package:reliver_tms/model/quick_docket_model/custList_response.dart';
import 'package:reliver_tms/model/quick_docket_model/quick_docket_submit_models/quick_docket_request.dart';
import 'package:reliver_tms/utils/date_format.dart';
import 'package:reliver_tms/utils/logging.dart';
import 'package:reliver_tms/utils/pref.dart';
import 'package:reliver_tms/utils/tmsapp_api.dart';
import 'package:intl/intl.dart';
import '../../model/dash_board_model/location_master.dart';
import '../../model/quick_docket_model/quick_docket_submit_models/quick_docket_response.dart';
import '../../model/quick_docket_model/transit_mode_response.dart';
import '../../utils/tmsapi_method.dart';
import '../../widgets/custom_loader.dart';
import '../../widgets/submit_alert_dialog.dart';
import '../../widgets/tost.dart';

enum ApiStatus { none, loading, done, error }

class QuickDocketController extends GetxController {
  final log = logger;

  List GeneralMasterTypeList = ["PAYTYP", "TRN"];

  RxList<BillingTypeList> pyaBasList = <BillingTypeList>[].obs;
  RxList<TransitMode> transitModeList = <TransitMode>[].obs;
  RxList<TransitMode> contentsModeList = <TransitMode>[].obs;
  RxList<TransitMode> PKGSModeList = <TransitMode>[].obs;
  RxList<TransitMode> bookingTypeModeList = <TransitMode>[].obs;
  RxList<CustList> customerList = <CustList>[].obs;
  RxList<LocationList> location = <LocationList>[].obs;

  Rx<ApiStatus> billingTypeApiStatus = ApiStatus.none.obs;
  Rx<ApiStatus> transitApiStatus = ApiStatus.none.obs;
  Rx<ApiStatus> contentsTypeApiStatus = ApiStatus.none.obs;
  Rx<ApiStatus> bookingTypeApiStatus = ApiStatus.none.obs;
  Rx<ApiStatus> packagingTypeApiStatus = ApiStatus.none.obs;

  TextEditingController noOfPackageController = TextEditingController();
  TextEditingController approxWeightController = TextEditingController();
  TextEditingController invoiceNoController = TextEditingController();
  TextEditingController docketNoController = TextEditingController();
  TextEditingController lengthController = TextEditingController();
  TextEditingController breadthController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController eWayBillNoController = TextEditingController();
  TextEditingController dateController = TextEditingController(
      text: DateFormat('yyyy-MM-dd').format(DateTime.now()));
  AppLoader appLoader = AppLoader();
  List<File> invoiceNoImageList = [];
  List<File> eWayBillNoImageList = [];

  FocusNode noOfPkgsFocusNode = FocusNode();
  FocusNode approxWeightFocusNode = FocusNode();
  FocusNode invoiceNoFocusNode = FocusNode();

  String originLocation = Pref().getBranchCode() == 'HQTR'
      ? Pref().getBaseLocation()
      : Pref().getBranchCode();
  RxString billingType = ''.obs;
  RxString packageType = ''.obs;
  RxString bookingType = ''.obs;
  RxString contentsType = ''.obs;
  String consignorId = '';
  String consignorName = '';
  String docketNm = "";
  String transitSelectId = "";
  String date = '';
  RxBool isInvoices = false.obs;
  RxBool isEWayBill = false.obs;

  void onInit(){
    billingTypeApi();
    transitTypeApi();
    contentsTypeApi();
    PKGSTypeApi();
    bookingTypeTypeApi();
    super.onInit();
  }

  ctrlClear() {
    noOfPackageController.clear();
    approxWeightController.clear();
    invoiceNoController.clear();
    docketNoController.clear();
    eWayBillNoController.clear();
  }

  void checkFiledValue({
    required BuildContext context,
    required GlobalKey<FormState> noOfPkgsFromKey,
    required GlobalKey<FormState> approxWeightFromKey,
    required GlobalKey<FormState> originLocationFromKey,
    required GlobalKey<FormState> destinationLocationFromKey,
    required GlobalKey<FormState> billingTypeFromKey,
    required GlobalKey<FormState> consignorFromKey,
    required GlobalKey<FormState> invoiceNoFromKey,
    required GlobalKey<FormState> transitModeFromKey,
    // required GlobalKey<FormState> heightFromKey,
    // required GlobalKey<FormState> breadthFromKey,
    // required GlobalKey<FormState> lengthFromKey,
    // required GlobalKey<FormState> bookingTypeFromKey,
    // required GlobalKey<FormState> packageTypeFromKey,
    // required GlobalKey<FormState> contentsTypeFromKey,
  }) {
    if (noOfPkgsFromKey.currentState!.validate() &&
        approxWeightFromKey.currentState!.validate() &&
        originLocationFromKey.currentState!.validate() &&
        destinationLocationFromKey.currentState!.validate() &&
        billingTypeFromKey.currentState!.validate() &&
        transitModeFromKey.currentState!.validate() &&
        // lengthFromKey.currentState!.validate() &&
        // breadthFromKey.currentState!.validate() &&
        // heightFromKey.currentState!.validate() &&
        // contentsTypeFromKey.currentState!.validate() &&
        // packageTypeFromKey.currentState!.validate() &&
        // bookingTypeFromKey.currentState!.validate() &&
        invoiceNoFromKey.currentState!.validate()) {
      quickDocketSubmitApi(context: context);
    }
  }

  ///Billing Type
  Future<void> billingTypeApi() async {
    billingTypeApiStatus.value = ApiStatus.loading;
    String url =
        "${ApiService.baseUrl}V1/Master/GetGeneralMasterData?CodeType=PAYTYP";
    try {
      final dio.Response response = await WebService.tmsGetRequest(url);
      if (response.statusCode == 200) {
        billingTypeApiStatus.value = ApiStatus.done;
        log.i(jsonDecode(response.data),
            error: "Billing Type Api ${response.statusMessage}");
        BillingTypeResponse billingTypeResponse =
            billingTypeResponseFromJson(response.data);
        pyaBasList.value = billingTypeResponse.billingTypeList;
      } else {
        billingTypeApiStatus.value = ApiStatus.error;
        log.e(jsonDecode(response.data),
            error: "Billing Type Api ${response.statusMessage}");
        if (kDebugMode) {
          print(response.statusMessage);
        }
      }
    } catch (error) {
      billingTypeApiStatus.value = ApiStatus.error;
      log.e(error, error: "Billing Type Api Error");
      if (kDebugMode) {
        print(error.reactive);
      }
    }
  }

  ///Transit Type
  Future<void> transitTypeApi() async {
    transitApiStatus.value = ApiStatus.loading;
    String url =
        "${ApiService.baseUrl}V1/Master/GetGeneralMasterData?CodeType=TRN";
    try {
      final dio.Response response = await WebService.tmsGetRequest(url);
      if (response.statusCode == 200) {
        log.i(jsonDecode(response.data),
            error: "Transit Type Api ${response.statusMessage}");
        TransitModeResponse transitModeResponse =
            transitModeResponseFromJson(response.data);
        transitModeList.value = transitModeResponse.transitModeList;
        transitApiStatus.value = ApiStatus.done;
      } else {
        transitApiStatus.value = ApiStatus.error;
        log.e(jsonDecode(response.data),
            error: "Transit Type Api ${response.statusMessage}");
        if (kDebugMode) {
          print(response.statusMessage);
        }
      }
    } catch (error) {
      transitApiStatus.value = ApiStatus.error;
      log.e(error, error: "Transit Type Api Error");
      if (kDebugMode) {
        print(error.reactive);
      }
    }
  }

  ///Contents Type
  Future<void> contentsTypeApi() async {
    contentsTypeApiStatus.value = ApiStatus.loading;
    String url =
        "${ApiService.baseUrl}V1/Master/GetGeneralMasterData?CodeType=PROD";
    try {
      final dio.Response response = await WebService.tmsGetRequest(url);
      if (response.statusCode == 200) {
        log.i(jsonDecode(response.data),
            error: "Transit Type Api ${response.statusMessage}");
        TransitModeResponse contentsResponse =
            transitModeResponseFromJson(response.data);
        contentsModeList.value = contentsResponse.transitModeList;
        contentsTypeApiStatus.value = ApiStatus.done;
      } else {
        contentsTypeApiStatus.value = ApiStatus.error;
        log.e(jsonDecode(response.data),
            error: "Transit Type Api ${response.statusMessage}");
        if (kDebugMode) {
          print(response.statusMessage);
        }
      }
    } catch (error) {
      contentsTypeApiStatus.value = ApiStatus.error;
      log.e(error, error: "Transit Type Api Error");
      if (kDebugMode) {
        print(error.reactive);
      }
    }
  }

  ///package type Type
  Future<void> PKGSTypeApi() async {
    packagingTypeApiStatus.value = ApiStatus.loading;
    String url =
        "${ApiService.baseUrl}V1/Master/GetGeneralMasterData?CodeType=PKGS";
    try {
      final dio.Response response = await WebService.tmsGetRequest(url);
      if (response.statusCode == 200) {
        log.i(jsonDecode(response.data),
            error: "Transit Type Api ${response.statusMessage}");
        TransitModeResponse PKGSResponse =
            transitModeResponseFromJson(response.data);
        PKGSModeList.value = PKGSResponse.transitModeList;
        packagingTypeApiStatus.value = ApiStatus.done;
      } else {
        packagingTypeApiStatus.value = ApiStatus.error;
        log.e(jsonDecode(response.data),
            error: "Transit Type Api ${response.statusMessage}");
        if (kDebugMode) {
          print(response.statusMessage);
        }
      }
    } catch (error) {
      packagingTypeApiStatus.value = ApiStatus.error;
      log.e(error, error: "Transit Type Api Error");
      if (kDebugMode) {
        print(error.reactive);
      }
    }
  }

  ///Contents Type
  Future<void> bookingTypeTypeApi() async {
    bookingTypeApiStatus.value = ApiStatus.loading;
    String url =
        "${ApiService.baseUrl}V1/Master/GetGeneralMasterData?CodeType=BKTYP";
    try {
      final dio.Response response = await WebService.tmsGetRequest(url);
      if (response.statusCode == 200) {
        log.i(jsonDecode(response.data),
            error: "Transit Type Api ${response.statusMessage}");
        TransitModeResponse contentsResponse =
            transitModeResponseFromJson(response.data);
        bookingTypeModeList.value = contentsResponse.transitModeList;
        bookingTypeApiStatus.value = ApiStatus.done;
      } else {
        bookingTypeApiStatus.value = ApiStatus.error;
        log.e(jsonDecode(response.data),
            error: "Transit Type Api ${response.statusMessage}");
        if (kDebugMode) {
          print(response.statusMessage);
        }
      }
    } catch (error) {
      bookingTypeApiStatus.value = ApiStatus.error;
      log.e(error, error: "Transit Type Api Error");
      if (kDebugMode) {
        print(error.reactive);
      }
    }
  }

  Future<void> custListApi({required BuildContext context}) async {
    appLoader.show();
    String url =
        "${ApiService.baseUrl}V1/Master/GetCustomerList?Search=%&Location=${Pref().getBaseLocation()}&Paybas=$billingType";
    print(url);
    final dio.Response response = await WebService.tmsGetRequest(url);
    appLoader.hide();
    try {
      if (response.statusCode == 200) {
        log.i(jsonDecode(response.data),
            error: "Customer List Api ${response.statusMessage}");

        CustListResponse custListResponse =
            custListResponseFromJson(response.data);

        customerList.value = custListResponse.custList;
      } else {
        customerList.clear();
        log.e(jsonDecode(response.data),
            error: "Customer List Api ${response.statusMessage}");
        TmsToast.msg('Docket check error ${response.statusMessage}');
        if (kDebugMode) {
          print(response.statusMessage);
        }
      }
    } catch (error) {
      customerList.clear();
      log.e(error, error: "Customer List Api Error");
      TmsToast.msg('No Data Found');
    }
  }

  ///Quick Docket
  Future<void> docketCheckApi({required BuildContext context}) async {
    appLoader.show();
    String addUrl =
        '?DocketNo=${docketNoController.text}&LocCode=${Pref().getBaseLocation()}&UserId=${Pref().getUserName()}';
    //docketNoController.text
    var response = await WebService.tmsPostRequest(
      url: ApiService.checkValidDocketNo + addUrl,
      body: '',
    );
    appLoader.hide();
    try {
      if (response.statusCode == 200) {
        CheckValidDocketNoResponse checkValidDocketNoResponse =
            checkValidDocketNoResponseFromJson(response.data);

        if (checkValidDocketNoResponse.status == 200) {
          if (checkValidDocketNoResponse.data.codeId == '1') {
            quickDocketSubmitApi(context: context);
            log.i(jsonDecode(response.data),
                error:
                    "Docket Check Api ${checkValidDocketNoResponse.message}");
            docketNoController.clear();
          } else {
            log.e(jsonDecode(response.data),
                error:
                    "Docket Check Api ${checkValidDocketNoResponse.message}");
            docketNoController.clear();
            TmsToast.msg('Please Enter valid Docket Number');
          }
        } else {
          log.e(jsonDecode(response.data),
              error: "Docket Check Api ${response.statusMessage}");
          TmsToast.msg(checkValidDocketNoResponse.message);
          docketNoController.clear();
        }
      } else {
        log.i(jsonDecode(response.data),
            error: "Docket Check Api ${response.statusMessage}");
        TmsToast.msg("Docket no check - ${response.statusMessage}");
        docketNoController.clear();
      }
    } catch (error) {
      appLoader.hide();
      log.e(error, error: "Docket Check Api Error");
      TmsToast.msg('Docket check error ${error.toString()}');
      docketNoController.clear();
    }
  }

  Future<String> getLocationCode(String value) async {
    String locationName = value;
    String locationCode = locationName.split("-")[0].replaceAll(" ", '');
    return locationCode;
  }

  /// Billing Type
  billingSelectType(String value) {
    for (var data in pyaBasList) {
      if (data.codeDesc == value) {
        billingType.value = data.codeId;
      }
    }
  }

  ///Contents Type
  contentsSelectType(String value) {
    for (var data in contentsModeList) {
      if (data.codeDesc == value) {
        contentsType.value = data.codeId;
      }
    }
  }

  ///Booking Type
  bookingSelectType(String value) {
    for (var data in bookingTypeModeList) {
      if (data.codeDesc == value) {
        bookingType.value = data.codeId;
      }
    }
  }

  ///package Type
  packageSelectType(String value) {
    for (var data in PKGSModeList) {
      if (data.codeDesc == value) {
        packageType.value = data.codeId;
      }
    }
  }

  /// Consignor Name
  consignorSelectName(String value) {
    consignorName = value;
    consignorId = customerList
        .where((innerValue) => innerValue.custnm.contains(value))
        .first
        .custcd;
  }

  findTransitSelectId(String value) {
    transitSelectId = transitModeList
        .where((innerValue) => innerValue.codeDesc.contains(value))
        .first
        .codeId;
  }

  ///Quick Docket Submit Request
  quickDocketApiRequest() {
    QuickDocketSubmitRequest quickDocketSubmitRequest =
        QuickDocketSubmitRequest(
      dockdt: DateAndTimeFormat().dayMonthYear,
      partYCode: consignorId,
      partyName: consignorName,
      orgncd: "${Pref().getBaseLocation()}",
      destcd: Pref().getNextLocation(),
      paybas: billingType.value,
      currFinYear: Pref().getFinYear(),
      baseCompanyCode: Pref().getCompanyCode(),
      pkgsno: int.parse(noOfPackageController.text),
      dockno: docketNoController.text,
      baseUserName: Pref().getUserName(),
      actuwt: int.parse(approxWeightController.text),
      invno: invoiceNoController.text,
      eWayBillNo: eWayBillNoController.text,
      trN_MOD: transitSelectId
      // eWayBillInvoiceDate:
      //     DateFormat('dd MMM yyyy').format(DateTime.parse(dateController.text)),
      // voLL: int.parse(lengthController.text),
      // voLB: int.parse(breadthController.text),
      // voLH: int.parse(heightController.text),
      // prodcd: contentsType.value,
      // pkgsty: packageType.value,
      // bookingType: bookingType.value,
    );
    return quickDocketSubmitRequest;
  }

  ///Quick Docket
  Future<void> quickDocketSubmitApi({required BuildContext context}) async {
    appLoader.show();
    var response = await WebService.tmsPostRequest(
      url: ApiService.quickDocketAPI,
      body: quickDocketSubmitRequestToJson(quickDocketApiRequest()),
    );
    appLoader.hide();
    try {
      if (response.statusCode == 200) {
        QuickDocketSubmitResponse quickDocketSubmitResponse =
            quickDocketSubmitResponseFromJson(response.data);
        if (quickDocketSubmitResponse.status == 200) {
          log.i(jsonDecode(response.data),
              error:
                  "Quick Docket Submit Api ${quickDocketSubmitResponse.message}");
          docketNm = quickDocketSubmitResponse.data.docketno.isEmpty
              ? ''
              : quickDocketSubmitResponse.data.docketno;
          ctrlClear();
          submitAlertDialog(
            context: context,
            isPrintShow: false,
            title: '${docketNm} Docket number create successfully',
            onTap: () {
              Get.toNamed(AppRoutes.dashboardScreen);
            },
            onTapText: 'Done',
            image: 'assets/images/dashboardimages/succes.png',
          );
        } else {
          log.e(jsonDecode(response.data),
              error:
                  "Quick Docket Submit Api ${quickDocketSubmitResponse.message}");
          TmsToast.msg(quickDocketSubmitResponse.message);
        }
      } else {
        TmsToast.msg("Quick Docket submit ${response.statusMessage}");
      }
    } catch (error) {
      TmsToast.msg('Quick Docket Submit error ${error.toString()}');
    }
  }
}
