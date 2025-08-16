import 'dart:io';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/common/widgets/image_picker.dart';
import 'package:newseat/models/getuserdetails_model.dart';
import 'package:newseat/models/usermodel.dart';
import '../../common/widgets/bottom_navigationbar.dart';

class ProfilesetupScreen extends StatefulWidget {
  final Map<String, dynamic>? userDetails;
  const ProfilesetupScreen({
    super.key,
    required this.userDetails,
  });

  @override
  State<ProfilesetupScreen> createState() => _ProfilesetupScreenState();
}

class _ProfilesetupScreenState extends State<ProfilesetupScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _mobileNumberController= TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _streetController =TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _districtController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  late UserModel _userModel;
  late GetUserDetails _getUserDetails;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('recieved data from previous screens ${widget.userDetails}');
    _getUserData();
    

  }

  void _getUserData() async{
    try{
      final doc = await FirebaseFirestore.instance.collection('users').doc(FirebaseAuth.instance.currentUser!.uid).get();
      print(doc);
      if(doc.exists){
        final userData = GetUserDetails.fromMap(doc.data()!);
        setState(() {
          _fullNameController.text= userData.fullName;
         _genderController.text=  userData.gender;
          _emailController.text= userData.emailAddress;
          _cityController.text=userData.cityAddress;
          _districtController.text=userData.districtAddress;
          _streetController.text=userData.streetAddress;
           _mobileNumberController.text=userData.mobileNumber;
        });
      }
    }catch(e){
      print(e);
    }
  }

  void _updateUserData() async{
    try{
      final updatedUser = GetUserDetails(
          fullName: _fullNameController.text,
          mobileNumber: _mobileNumberController.text,
          emailAddress: _emailController.text,
          streetAddress: _streetController.text,
          cityAddress: _cityController.text,
          districtAddress: _districtController.text,
          gender: _genderController.text
      );
      await FirebaseFirestore.instance.collection('users').doc(FirebaseAuth.instance.currentUser!.uid).set(updatedUser.toMap(), SetOptions(merge: true));
      Fluttertoast.showToast(msg: 'Userdetails has been updated.');

      //optionally clearing all the fields
      _fullNameController.clear();
      _mobileNumberController.clear();
      _emailController.clear();
      _streetController.clear();
      _cityController.clear();
      _genderController.clear();
      _districtController.clear();
      
    }catch(e){
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            'Profile',
          style: TextStyle(
            fontWeight: FontWeight.w500
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20.0, left: 18, right: 18),
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Stack(
                children:[
                CircleAvatar(
                  radius: 50,
                  backgroundImage:  AssetImage('assets/images/logo/user.png') ,
                ),
              Padding(
                padding: const EdgeInsets.only(top: 65.0, left: 73),
                child: GestureDetector(
                  onTap: (){
                 //   _onCameraIconTapped();
                  },
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.secondaryGreen,
                    ),
                    child: Icon(
                        Icons.camera_alt_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              )
          ],
              ),
            ),
            SizedBox(height: 30,),
            Column(
              children: [
                Container(
                  height: 55,
                 // width: 360,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black.withOpacity(0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextField(
                      controller: _fullNameController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Full Name',
                        hintStyle: TextStyle(
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15,),
                Container(
                  height: 55,
                 // width: 360,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black.withOpacity(0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextField(
                      controller: _mobileNumberController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Your mobile number',
                        hintStyle: TextStyle(
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15,),
                Container(
                  height: 55,
                 // width: 360,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black.withOpacity(0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Email',
                        hintStyle: TextStyle(
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15,),
                Container(
                  height: 55,
                 // width: 360,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black.withOpacity(0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextField(
                      controller: _streetController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Street',
                        hintStyle: TextStyle(
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15,),
                Container(
                  height: 55,
                 // width: 360,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black.withOpacity(0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextField(
                      controller: _cityController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'City',
                        hintStyle: TextStyle(
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15,),
                Container(
                  height: 55,
                 // width: 360,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black.withOpacity(0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextField(
                      controller: _districtController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'District',
                        hintStyle: TextStyle(
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 54,
                      width: 174,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColors.secondaryGreen,
                        )
                      ),
                      child:Center(
                        child: Text(
                          'Cancel'
                        ),
                      ) ,
                    ),
                    InkWell(
                      onTap: (){
                        _updateUserData();
                      },
                      child: Container(
                        height: 54,
                        width: 174,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                              color: AppColors.secondaryGreen,
                        ),
                        child:Center(
                          child: Text(
                              'Save',
                            style: TextStyle(
                              color: Colors.white
                            ),
                          ),
                        ) ,
                      ),
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      ),

    );
  }
}
