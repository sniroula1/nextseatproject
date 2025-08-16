import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/models/voucher_model.dart';

import '../../common/widgets/bottom_navigationbar.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  List<VoucherModel> _voucherList = [];

  @override
  void initState() {
    super.initState();
    _fetchOfferDetails();
  }

  Future<void> _fetchOfferDetails() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('voucher_details')
          .get();

      setState(() {
        _voucherList = snapshot.docs.map((doc) {
          final data = doc.data();
          return VoucherModel(
            voucherName: data['voucherName'] ?? '',
            validDate: data['validDate'] ?? '',
            percentOff: data['percentOff'] ?? 0,
            minSpend: data['minSpend'] ?? 0,
            cashPriceOff: data['cashPriceOff'] ?? 0,
          );
        }).toList();
      });
    } catch (e) {
      print("Error fetching vouchers: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Offer'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20),
        child: _voucherList.isEmpty
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
          itemCount: _voucherList.length,
          itemBuilder: (context, index) {
            final voucher = _voucherList[index];
            return Container(
              margin: EdgeInsets.only(bottom: 12),
              height: 65,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.secondaryGreen),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${voucher.percentOff}% off',
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: Colors.deepOrange),
                        ),
                        Text(
                          voucher.voucherName,
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black
                                  .withOpacity(0.4)),
                        ),
                      ],
                    ),
                    Container(
                      height: 45,
                      width: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.secondaryGreen,
                      ),
                      child: Center(
                        child: Text(
                          'Collect',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BNavigationbar(index: 3),
    );
  }
}
