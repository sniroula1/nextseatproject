import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:newseat/models/driver_model.dart';

class DriverService{
  Future<DriverModel> getDriverDetails(String uid)async{
    DocumentSnapshot documentSnapshot = await FirebaseFirestore.instance.collection('driver_details').doc(uid).get();
    return DriverModel.fromMap(documentSnapshot.data() as Map<String, dynamic>);
  }
}
