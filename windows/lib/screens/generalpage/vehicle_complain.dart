import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:newseat/l10n/app_localizations.dart';

import '../../common/styles/colors.dart';

class VehicleComplain extends StatefulWidget {
  const VehicleComplain({super.key});

  @override
  State<VehicleComplain> createState() => _VehicleComplainState();
}

class _VehicleComplainState extends State<VehicleComplain> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _complainController = TextEditingController();
  String? selectedComplaint;


  Future<void> submitComplaint({
    required String complainText,
    required String complainType,
}) async{
    final uid= FirebaseAuth.instance.currentUser!.uid;
    if(uid== null) return;

    final complainData={
      'uid':uid,
      'complainText':complainText,
      'complainType':complainType,
      'timestamp': FieldValue.serverTimestamp()
    };

    try{
      await FirebaseFirestore.instance.collection('complain').add(complainData);
      Fluttertoast.showToast(msg: 'Complaint submitted sucessfully.');
    }catch(e){
      Fluttertoast.showToast(msg: 'Failed to submit complaint: $e');
    }

  }

  void showCustomAlertDialogBox(BuildContext context){
    showDialog(
        context: context,
        builder: (BuildContext dialogBox ){
          return AlertDialog(
            content:Container(
              height: 355,
              width: 355,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 45.0),
                    child: Image.asset(
                        'assets/images/welcome/tick.png',
                      height: 124,
                      width: 124,
                    ),
                  ),
                  SizedBox(height: 10,),
                  Text(
                    'Send successful',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Your complain has been send successful.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black.withOpacity(0.3)
                    ),
                  ),
                  SizedBox(height: 15,),
                  InkWell(
                    onTap: (){
                     Navigator.of(context).pop();
                    },
                    child:Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.secondaryGreen
                        ),
                        child: Center(
                          child: Text(
                            'Back Home',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w500
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            )
          );
        }
    );
  }

  final List<String> complaintOptions = [
    'Vehicle not clean',
    'Rude behavior',
    'Didn\'t lead me to my correct location',
    'Unhygienic rider',
    'Overcharged',
    'Other',
  ];

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _complainController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios_rounded),
        ),
        title: Text(AppLocalizations.of(context)!.complain),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0, right: 18, top: 30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
          Container(
            height: 60,
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey.shade100,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedComplaint,
              hint: Text(AppLocalizations.of(context)!.selectacomplaint),
              // isExpanded: true,
              icon: Icon(Icons.arrow_drop_down),
              items: complaintOptions.map((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(option),
                );
              }).toList(),
              onChanged: (String? value) {
                setState(() {
                  selectedComplaint = value!;
                });
              },
            ),
          ),
              ),
              SizedBox(height: 20,),
              Container(
                height:120,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black.withOpacity(0.3),
                  ),
                  borderRadius: BorderRadius.circular(10)
                ),
                child:Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: TextFormField(
                    controller: _complainController,
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.pleaseenteryourcomplaintshere,
                      border: InputBorder.none
                    ),
                    maxLines: 4,
                      validator: (value) => value!.isEmpty? 'Please enter your complaints here.': null
                  ),
                ),
              ),
              SizedBox(height: 30,),
          InkWell(
            onTap: (){
              showCustomAlertDialogBox(context);
            },
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: GestureDetector(
                onTap: (){
                  if(_formKey.currentState!.validate()){
                    submitComplaint(
                        complainText: _complainController.text.trim(),
                        complainType: selectedComplaint!,
                    );
                  }
                },
                child: Container(
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.secondaryGreen
                  ),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context)!.submit,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
            ],
          ),
        ),
      ),
    );
  }
}
