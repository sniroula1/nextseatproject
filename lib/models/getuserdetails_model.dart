import 'package:flutter/material.dart';

class GetUserDetails{
   final String fullName;
   final String mobileNumber;
   final String emailAddress;
   final String streetAddress;
   final String cityAddress;
   final String districtAddress;
   final String gender;

  GetUserDetails({
    required this.fullName,
    required this.mobileNumber,
    required this.emailAddress,
    required this.streetAddress,
    required this.cityAddress,
    required this.districtAddress,
    required this.gender,
});
  factory GetUserDetails.fromMap(Map<String, dynamic>data){
    return GetUserDetails(
        fullName: data['name']??'',
        mobileNumber: data['phoneNumber']??'',
        emailAddress: data['email']??'',
        streetAddress: data['streetAddress']??'',
        cityAddress: data['cityAddress']??'',
        districtAddress: data['districtAddress']??'',
        gender: data['gender']??''
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': fullName,
      'phoneNumber': mobileNumber,
      'email': emailAddress,
      'streetAddress': streetAddress,
      'cityAddress': cityAddress,
      'districtAddress': districtAddress,
      'gender': gender,
    };
  }


}