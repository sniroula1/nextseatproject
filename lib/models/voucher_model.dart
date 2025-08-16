import 'package:flutter/material.dart';

class VoucherModel {
  final String voucherName;
  final String validDate;
  final String percentOff;
  final String minSpend;
  final String cashPriceOff;

  VoucherModel({
    required this.voucherName,
    required this.validDate,
    required this.percentOff,
    required this.minSpend,
    required this.cashPriceOff,
});

  factory VoucherModel.fromMap(Map<String, dynamic> voucherdata){
    return VoucherModel(
        voucherName: voucherdata['voucherName'],
        validDate: voucherdata['validDate'],
        percentOff: voucherdata['percentOff'],
        minSpend: voucherdata['minSpend'],
        cashPriceOff: voucherdata['cashPriceOff']);
  }
}