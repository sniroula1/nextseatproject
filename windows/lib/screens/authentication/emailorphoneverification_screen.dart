import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:newseat/screens/firebase_logic/auth_services.dart';
import '../../common/styles/colors.dart';

class PhoneverificationScreen extends StatefulWidget {
  const PhoneverificationScreen({super.key});

  @override
  State<PhoneverificationScreen> createState() => _PhoneverificationScreenState();
}

class _PhoneverificationScreenState extends State<PhoneverificationScreen>{

  TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    phoneController.dispose();
  }

  void phoneSignIn(){
    FirebaseAuthMethods(FirebaseAuth.instance).sendCode(
        phoneController.text,
        context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back_ios_rounded),
        ),
      ),
      body: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 18.0, right: 18),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(
                'assets/images/logo/otp.jpeg',
                height: 400,
                width: MediaQuery.of(context).size.width,
              //  fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 50,),
          Center(
            child: Text(
              'Your Phone!',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 30
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 6),
            child: Text(
              'We will send you one time password on this mobile number',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black.withOpacity(0.4)
              ),
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: TextField(
              controller: phoneController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.phone),
                labelText: 'Enter Phone Number',
                labelStyle: TextStyle(
                  color: Colors.grey,
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black
                  ),
                ),
                focusedBorder:UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.secondaryGreen,
                  )
                )
              ),
            ),
          ),
          SizedBox(height: 50,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: GestureDetector(
            onTap: ()async{
              String number = phoneController.text.trim();
              if (number.isEmpty || number.length < 10) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Please enter a valid phone number.')),
                );
                return;
              }
              try {
                await FirebaseAuthMethods(FirebaseAuth.instance).sendCode(
                  number,
                  context,
                );
              } catch (e, stackTrace) {
                // Show error to user
                print(e);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('An error occurred: $e')),
                );
              }
            },
            child: Container(
                        height: 55,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.secondaryGreen,
                        ),
                        child: Center(
                          child: Text(
                            'Send OTP',
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
          ),
        ),
        ],
      )
    );
  }
}
