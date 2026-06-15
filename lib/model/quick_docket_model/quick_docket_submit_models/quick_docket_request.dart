// To parse this JSON data, do
//
//     final quickDocketSubmitRequest = quickDocketSubmitRequestFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

QuickDocketSubmitRequest quickDocketSubmitRequestFromJson(String str) => QuickDocketSubmitRequest.fromJson(json.decode(str));

String quickDocketSubmitRequestToJson(QuickDocketSubmitRequest data) => json.encode(data.toJson());

class QuickDocketSubmitRequest {
  final String dockdt;
  final String partYCode;
  final String partyName;
  final String orgncd;
  final String paybas;
  final String trN_MOD;
  final String currFinYear;
  final String baseCompanyCode;
  final String destcd;
  final int pkgsno;
  final int actuwt;
  final String invno;
  final String dockno;
  final String eWayBillNo;
  final String baseUserName;
  // final int voLL;
  // final int voLB;
  // final int voLH;
  // final String eWayBillInvoiceDate;
  // final String prodcd;
  // final String pkgsty;
  // final String bookingType;

  QuickDocketSubmitRequest({
    required this.dockdt,
    required this.partYCode,
    required this.partyName,
    required this.orgncd,
    required this.paybas,
    required this.currFinYear,
    required this.baseCompanyCode,
    required this.destcd,
    required this.trN_MOD,
    required this.pkgsno,
    required this.actuwt,
    required this.invno,
    required this.dockno,
    required this.eWayBillNo,
    required this.baseUserName,
    // required this.voLL,
    // required this.voLB,
    // required this.voLH,
    // required this.eWayBillInvoiceDate,
    // required this.prodcd,
    // required this.pkgsty,
    // required this.bookingType,
  });

  factory QuickDocketSubmitRequest.fromJson(Map<String, dynamic> json) => QuickDocketSubmitRequest(
    dockdt: json["dockdt"],
    partYCode: json["partY_CODE"],
    partyName: json["party_name"],
    orgncd: json["orgncd"],
    paybas: json["paybas"],
    currFinYear: json["currFinYear"],
    baseCompanyCode: json["baseCompanyCode"],
    destcd: json["destcd"],
    pkgsno: json["pkgsno"],
    actuwt: json["actuwt"],
    invno: json["invno"],
    dockno: json["dockno"],
    eWayBillNo: json["eWayBillNo"],
    baseUserName: json["baseUserName"],
    trN_MOD: json["trN_MOD"]
    // voLL: json["voL_L"],
    // voLB: json["voL_B"],
    // voLH: json["voL_H"],
    // eWayBillInvoiceDate: json["eWayBillInvoiceDate"],
    // prodcd: json["prodcd"],
    // pkgsty: json["pkgsty"],
    // bookingType: json["bookingType"],
  );

  Map<String, dynamic> toJson() => {
    "dockdt": dockdt,
    "partY_CODE": partYCode,
    "party_name": partyName,
    "orgncd": orgncd,
    "paybas": paybas,
    "currFinYear": currFinYear,
    "baseCompanyCode": baseCompanyCode,
    "destcd": destcd,
    "pkgsno": pkgsno,
    "actuwt": actuwt,
    "invno": invno,
    "dockno": dockno,
    "eWayBillNo": eWayBillNo,
    "baseUserName": baseUserName,
    "trN_MOD":trN_MOD
    // "voL_L": voLL,
    // "voL_B": voLB,
    // "voL_H": voLH,
    // "eWayBillInvoiceDate": eWayBillInvoiceDate,
    // "prodcd": prodcd,
    // "pkgsty": pkgsty,
    // "bookingType": bookingType,
  };
}
