// import 'dart:convert';
//
// QuickDocketSubmitRequest quickDocketSubmitRequestFromJson(String str) => QuickDocketSubmitRequest.fromJson(json.decode(str));
//
// String quickDocketSubmitRequestToJson(QuickDocketSubmitRequest data) => json.encode(data.toJson());
//
// class QuickDocketSubmitRequest {
//   final String dockdt;
//   final String partYCode;
//   final String partyName;
//   final String orgncd;
//   final String paybas;
//   final String trNMod;
//   final String currFinYear;
//   final String baseCompanyCode;
//   final String destcd;
//   final int pkgsno;
//   final int actuwt;
//   final String dockno;
//   final String baseUserName;
//   final List<DocketInvoiceList> docketInvoiceList;
//
//   QuickDocketSubmitRequest({
//     required this.dockdt,
//     required this.partYCode,
//     required this.partyName,
//     required this.orgncd,
//     required this.paybas,
//     required this.trNMod,
//     required this.currFinYear,
//     required this.baseCompanyCode,
//     required this.destcd,
//     required this.pkgsno,
//     required this.actuwt,
//     required this.dockno,
//     required this.baseUserName,
//     required this.docketInvoiceList,
//   });
//
//   factory QuickDocketSubmitRequest.fromJson(Map<String, dynamic> json) => QuickDocketSubmitRequest(
//     dockdt: json["dockdt"],
//     partYCode: json["partY_CODE"],
//     partyName: json["party_name"],
//     orgncd: json["orgncd"],
//     paybas: json["paybas"],
//     trNMod: json["trN_MOD"],
//     currFinYear: json["currFinYear"],
//     baseCompanyCode: json["baseCompanyCode"],
//     destcd: json["destcd"],
//     pkgsno: json["pkgsno"],
//     actuwt: json["actuwt"],
//     dockno: json["DOCKNO"],
//     baseUserName: json["baseUserName"],
//     docketInvoiceList: List<DocketInvoiceList>.from(json["docketInvoiceList"].map((x) => DocketInvoiceList.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "dockdt": dockdt,
//     "partY_CODE": partYCode,
//     "party_name": partyName,
//     "orgncd": orgncd,
//     "paybas": paybas,
//     "trN_MOD": trNMod,
//     "currFinYear": currFinYear,
//     "baseCompanyCode": baseCompanyCode,
//     "destcd": destcd,
//     "pkgsno": pkgsno,
//     "actuwt": actuwt,
//     "DOCKNO": dockno,
//     "baseUserName": baseUserName,
//     "docketInvoiceList": List<dynamic>.from(docketInvoiceList.map((x) => x.toJson())),
//   };
// }
//
// class DocketInvoiceList {
//   final String invno;
//   final String eWayBillNo;
//   final List<String> invImage;
//   final List<String> ewayBillImage;
//
//   DocketInvoiceList({
//     required this.invno,
//     required this.eWayBillNo,
//     required this.invImage,
//     required this.ewayBillImage,
//   });
//
//   factory DocketInvoiceList.fromJson(Map<String, dynamic> json) => DocketInvoiceList(
//     invno: json["invno"],
//     eWayBillNo: json["eWayBillNo"],
//     invImage: List<String>.from(json["invImage"].map((x) => x)),
//     ewayBillImage: List<String>.from(json["ewayBillImage"].map((x) => x)),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "invno": invno,
//     "eWayBillNo": eWayBillNo,
//     "invImage": List<dynamic>.from(invImage.map((x) => x)),
//     "ewayBillImage": List<dynamic>.from(ewayBillImage.map((x) => x)),
//   };
// }
