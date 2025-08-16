import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/screens/authentication/emailorphoneverification_screen.dart';
import 'package:newseat/screens/authentication/signup_screen.dart';
import 'package:newseat/screens/chatpage/chat_homepage.dart';
import 'package:newseat/screens/home/homepage_screen.dart';
import 'package:newseat/screens/home/location_page.dart';

import '../../common/widgets/showSnackBar.dart';
import '../firebase_logic/auth_services.dart';
import '../transport/select_transport.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              //width: 320,
              child: Text(
                'Sign in with your email or phone number',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 22,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            SizedBox(height: 20),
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
                  controller: _emailController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Email or Phone Number',
                    hintStyle: TextStyle(color: Colors.black.withOpacity(0.2)),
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
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        obscureText: true,
                        controller: _passwordController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Enter your Password',
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.2),
                          ),
                        ),
                      ),
                    ),
                    Icon(
                      Icons.visibility_off_outlined,
                      size: 18,
                      color: Colors.black.withOpacity(0.5),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 2),
            InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => PhoneverificationScreen(),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 280.0, top: 2),
                child: Text(
                  'Forget Password?',
                  style: TextStyle(color: Colors.red, fontSize: 13),
                ),
              ),
            ),
            SizedBox(height: 30),
            InkWell(
              onTap: () async {
                if (_emailController.text.isEmpty ||
                    _passwordController.text.isEmpty) {
                  showSnackBar(
                    context,
                    'Please enter both email and passsword',
                  );
                  return;
                }
                await FirebaseAuthMethods(
                  FirebaseAuth.instance,
                ).signInWithEmail(
                  email: _emailController.text,
                  password: _passwordController.text,
                  context: context,
                );
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => MapPage()));
              },
              child: Container(
                height: 55,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.secondaryGreen,
                ),
                child: Center(
                  child: Text(
                    'Sign In',
                    style: TextStyle(fontSize: 17, color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 18),
            Row(
              children: [
                Expanded(child: Divider(color: Colors.black.withOpacity(0.3))),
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
                Expanded(child: Divider(color: Colors.black.withOpacity(0.3))),
              ],
            ),
            SizedBox(height: 18),
            InkWell(
              onTap: () async {
                // try {
                //   final user = await FirebaseAuthMethods(
                //     FirebaseAuth.instance,
                //   ).signInWithGoogle(context);
                //
                //   if (user != null) {
                //     Navigator.of(context).pushReplacement(
                //       MaterialPageRoute(builder: (context) => MapPage()),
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
                        'Sign in with Gmail',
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
            SizedBox(height: 18),
            InkWell(
              onTap: () async {
                try {
                  final user = await FirebaseAuthMethods(
                    FirebaseAuth.instance,
                  ).signInWithFacebook(context);

                  if (user != null) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => MapPage()),
                    );
                    (Route<dynamic> route) => false;
                  } else {
                    showSnackBar(context, 'Sign in was cancelled or failed.');
                    print('Sign-in returned null user.');
                  }
                } catch (e) {
                  showSnackBar(context, 'Sign up failed. Try again.');
                  print('Sign in error: $e');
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
                        'Sign in with Facebook',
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
            SizedBox(height: 18),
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
                      'Sign in with Apple',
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
                  'Don\'t have an account? ',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.black.withOpacity(0.5),
                    fontSize: 15,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                  child: Text(
                    'Sign Up',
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
    );
  }
}
