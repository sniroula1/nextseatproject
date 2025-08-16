import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/screens/settings/changepassword_page.dart';

class EmailVerificationPage extends StatelessWidget {
  const EmailVerificationPage({super.key});

  void sendEmailVerification(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
      Fluttertoast.showToast(msg: 'Verification email sent!');
    } else {
      Fluttertoast.showToast(msg: 'User is already verified or not logged in.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        leading:IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios_rounded)
        ),
        title: const Text('Verify Your Email'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0,
        vertical: 50),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Logged in as: ',
                  style: const TextStyle(
                      fontSize: 16),
                ),
                Text(
                  '${user?.email ?? 'No user'}',
                  style:  TextStyle(
                      fontSize: 16,
                    fontWeight:FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
             InkWell(
                onTap: (){
                  sendEmailVerification(context);
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=> ChangepasswordPage()));
                },
               child:Container(
                 height: 55,
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(10),
                   color: AppColors.secondaryGreen,
                 ),
                 child: Center(
                   child: Text(
                     'Send Verification Email',
                     style: TextStyle(
                       fontSize: 17,
                       color: Colors.white,
                     ),
                   ),
                 ),
               ),
                ),
          ],
        ),
      ),
    );
  }
}
