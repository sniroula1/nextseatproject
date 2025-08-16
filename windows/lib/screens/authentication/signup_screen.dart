import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/common/widgets/showSnackBar.dart';
import 'package:newseat/screens/authentication/signin_screen.dart';
import 'package:newseat/screens/chatpage/chat_homepage.dart';
import 'package:newseat/screens/firebase_logic/auth_services.dart';
import 'package:newseat/screens/home/homepage_screen.dart';

import '../transport/select_transport.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String? selectedGender;
  bool? isChecked;
  final List<String> gender = ['Male', 'Female', 'Other'];
  bool _isPasswordValid = true;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.of(context).pop();
        //   },
        //   icon: Icon(Icons.arrow_back_ios_rounded),
        // ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                //width: 320,
                child: Text(
                  'Sign up with your email or phone number',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 22,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 55,
                //width: 360,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black.withOpacity(0.3)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Name',
                      hintStyle: TextStyle(
                        color: Colors.black.withOpacity(0.2),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 18),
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
                    controller: emailController,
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
              SizedBox(height: 18),
              Container(
                height: 55,
                //width: 360,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black.withOpacity(0.3)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: passwordController,
                    obscureText: true,
                    onChanged: (value) {
                      setState(() {
                        _isPasswordValid = value.length >= 6;
                      });
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Password',
                      hintStyle: TextStyle(
                        color: Colors.black.withOpacity(0.2),
                      ),
                    ),
                  ),
                ),
              ),
              if (_isPasswordValid)
                Padding(
                  padding: const EdgeInsets.only(top: 5, left: 4),
                  child: Text(
                    'Password must be atleast 6 characters.',
                    style: TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              SizedBox(height: 18),
              Container(
                height: 55,
                width: 410,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black.withOpacity(0.3)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedGender,
                      hint: Text(
                        'Select Gender',
                        style: TextStyle(color: Colors.black.withOpacity(0.2)),
                      ),
                      // isExpanded: true,
                      icon: Icon(Icons.arrow_drop_down),
                      items:
                          gender.map((String option) {
                            return DropdownMenuItem<String>(
                              value: option,
                              child: Text(option),
                            );
                          }).toList(),
                      onChanged: (String? value) {
                        setState(() {
                          selectedGender = value!;
                        });
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isChecked = isChecked != null ? !isChecked! : false;
                      });
                    },
                    child: Icon(
                      isChecked != null && isChecked!
                          ? Icons.check_box_rounded
                          : Icons.check_box_outline_blank_rounded,
                      size: 18,
                      color: AppColors.secondaryGreen,
                    ),
                  ),
                  SizedBox(width: 5),
                  Container(
                    width: 325,
                    child: RichText(
                      text: TextSpan(
                        text: 'By signing up, you agree to the ',
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.5),
                          fontSize: 14,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: 'Terms of service ',
                            style: TextStyle(
                              color: AppColors.primaryGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          TextSpan(
                            text: 'and ',
                            style: TextStyle(
                              color: Colors.black.withOpacity(0.5),
                              fontSize: 14,
                            ),
                          ),
                          TextSpan(
                            text: ' Privacy policy.',
                            style: TextStyle(
                              color: AppColors.primaryGreen,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (isChecked != null && !isChecked!)
                Text(
                  'You must agree to the terms and conditions',
                  style: TextStyle(fontSize: 12, color: Colors.red),
                ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () async {
                  if (nameController.text.isEmpty ||
                      emailController.text.isEmpty ||
                      passwordController.text.isEmpty ||
                      selectedGender == null ||
                      selectedGender!.isEmpty) {
                    showSnackBar(context, 'Please fill in all the fields');
                  }

                  try {
                    final user = await FirebaseAuthMethods(
                      FirebaseAuth.instance,
                    ).signUpWithEmail(
                      name: nameController.text,
                      email: emailController.text,
                      password: passwordController.text,
                      gender: selectedGender ?? '',
                      context: context,
                    );

                    if (user != null) {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => ChatHomepage()),
                      );
                    }
                  } catch (e) {
                    showSnackBar(context, 'Signup failed: ${e.toString()}');
                  }
                },
                child: Container(
                  height: 55,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.secondaryGreen,
                  ),
                  child: Center(
                    child: Text(
                      'Sign Up',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Divider(color: Colors.black.withOpacity(0.3)),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 6.0, right: 6),
                    child: Text(
                      'or',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.black.withOpacity(0.2),
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(color: Colors.black.withOpacity(0.3)),
                  ),
                ],
              ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () async {
                  // try {
                  //   final user = await FirebaseAuthMethods(
                  //     FirebaseAuth.instance,
                  //   ).signInWithGoogle(context);
                  //
                  //   if (user != null) {
                  //     Navigator.of(context).pushReplacement(
                  //       MaterialPageRoute(
                  //         builder: (context) => SelectTransport(),
                  //       ),
                  //     );
                  //     (Route<dynamic> route) => false;
                  //   } else {
                  //     showSnackBar(context, 'Sign in was cancelled or failed.');
                  //     print('Sign-in returned null user.');
                  //   }
                  // } catch (e) {
                  //   showSnackBar(context, 'Sign up failed. Try again.');
                  //   print('Sign in error: $e');
                  // }
                },
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black.withOpacity(0.4)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/logo/Gmail.png',
                          height: 24,
                          width: 24,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Sign up with Gmail',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              InkWell(
                onTap: () async {
                  final user = await FirebaseAuthMethods(
                    FirebaseAuth.instance,
                  ).signInWithFacebook(context);
                  if (user != null) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => SelectTransport(),
                      ),
                    );
                  } else {
                    showSnackBar(context, 'Sign in was cancelled or failed.');
                  }
                },
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black.withOpacity(0.4)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/logo/Facebook.png',
                          height: 24,
                          width: 24,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Sign up with Facebook',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black.withOpacity(0.4)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/logo/Apple.png',
                        height: 24,
                        width: 24,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Sign up with Apple',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.black.withOpacity(0.5),
                      fontSize: 15,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => SigninScreen()),
                      );
                    },
                    child: Text(
                      'Sign in',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondaryGreen,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
