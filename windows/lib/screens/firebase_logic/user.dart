import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserCreation{
  final FirebaseFirestore _firebaseFirestore;
  UserCreation(this._firebaseFirestore);

  final userId= FirebaseAuth.instance.currentUser!.uid;

  ///get user information
  Future<void> getUserInfo(
      String name,
      String email,
      String gender,
      ) async{
    DocumentSnapshot documentSnapshot= await FirebaseFirestore.instance.collection('users').doc(userId).get();
    if(documentSnapshot.exists){
      Map<String, dynamic> data= documentSnapshot.data() as Map<String, dynamic>;
      name = data['name'];
      email= data['email'];
      gender= data['gender'];

    }
  }

}