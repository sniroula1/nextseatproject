import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:newseat/screens/home/homepage_screen.dart';

import '../../common/widgets/showSnackBar.dart';
import '../authentication/phoneverification_screen.dart';

class FirebaseAuthMethods{
  final FirebaseAuth _firebaseAuth;
  FirebaseAuthMethods(this._firebaseAuth);//constructor

  ///get current user
  User? getCurrentUser()=> _firebaseAuth.currentUser!;

  ///send email verification
  Future<void> sendEmailVerification(BuildContext context) async{
    try{
      await _firebaseAuth.currentUser!.sendEmailVerification();
      showSnackBar(context, 'Verification email sent!');
    }on FirebaseException catch(e){
      showSnackBar(context, e.message!);
    }
  }

  ///email&password signup
  Future<User?> signUpWithEmail({
    required String name,
    required String email,
    required String password,
    required String gender,
    required BuildContext context,
})async{
  try{
    UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
    email: email,
    password: password
  );
    await sendEmailVerification(context);

    await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set(
      {
        'name':name,
        'email':email,
        'gender': gender,
        'uid':userCredential.user!.uid,
        'createdAt':DateTime.now()
      }
    );
  }on FirebaseAuthException catch(e){
    showSnackBar(context, e.message!);
  }
  }
  ///login in with email&password
  Future<void> signInWithEmail({
    required String email,
    required String password,
    required BuildContext context,
})async{
    try{
      await _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
      showSnackBar(context, 'Signed in sucessfully');
      ///check whether email is verified or not
      // if(!(_firebaseAuth.currentUser?.emailVerified?? false)){
      //   showSnackBar(context, 'Please verify your email before signing in');
      // }


    }on FirebaseAuthException catch(e){
      if(e.code == 'user-not-found'){
        showSnackBar(context, 'No user found for that email.');
      }else if(e.code == 'wrong-password'){
        showSnackBar(context, 'Wrong Password');
      }else{
        showSnackBar(context, e.message?? 'An error occured');
      }
    }catch(e){
      showSnackBar(context, 'Something went wrong.Please try again.');
    }
  }

  ///google sign in
  Future<User?> signInWithGoogle(BuildContext context)async{
   // try{
   //   //1.google sign in package haleko huncha jasle garda suru ma jun jun devices phone ma google login cha tyo display garaucha
   //   final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
   //   print('GoogleSignIn was cancelled by user');
   //   if (googleUser == null) {
   //     // User canceled the sign-in
   //     return null;
   //   }
   //   //2.jun id ma userle click garcha teslai authenticate garney
   //   final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
   //   //3.userko data google auth ma store huncha tya bata hamile access token ra id token line credential banaunulai
   //   if(googleAuth?.accessToken != null && googleAuth?.idToken != null){
   //     final credential = GoogleAuthProvider.credential(
   //       accessToken: googleAuth?.accessToken,
   //       idToken: googleAuth?.idToken,
   //     );
   //     //4.tyo create gareko credential lai signinwithcred ma pass garne
   //     final UserCredential userCredential =
   //     await _firebaseAuth.signInWithCredential(credential);
   //
   //     // if(userCredential != null){
   //     //   if(userCredential.additionalUserInfo!.isNewUser){
   //     //
   //     //   }
   //     // }
   //
   //     return userCredential.user;
   //   }
   // }catch(e){
   //   print('Error in signInWithGoogle: $e');
   //   return null;
   // }
  }

  ///phone otp
  Future<void> sendCode(String number, BuildContext context) async{
    TextEditingController codeController = TextEditingController();
    //phone number printing
    debugPrint('Raw phonenumber input: $number');

    //formatted number
    String formattedNumber = number.startsWith('+')? number: '+977$number';
    debugPrint('Formatted phone number: $formattedNumber');

    try{
      await _firebaseAuth.verifyPhoneNumber(
          phoneNumber: formattedNumber,
          timeout: const Duration(seconds: 60),
          //if the user passes the phone number and completes their verification
          verificationCompleted: (PhoneAuthCredential credential) async {
            await _firebaseAuth.signInWithCredential(credential);
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>HomepageScreen()));
          },
          //what if the verification fails
          verificationFailed: (FirebaseAuthException e){
            showSnackBar(context, e.message!);
          },
          codeSent: (String verificationId, int? resendToken) async {
             showOTPDialog(
              context: context,
              codeController: codeController,
              onPressed: () async {
                try {
                  PhoneAuthCredential credential = PhoneAuthProvider.credential(
                    verificationId: verificationId,
                    smsCode: codeController.text.trim(),
                  );

                  await _firebaseAuth.signInWithCredential(credential);

                  Navigator.of(context).pop(); // Close dialog
                 // Get.offAllNamed('/home');
                } on FirebaseAuthException catch (e) {
                  showSnackBar(context, e.message ?? 'Invalid code');
                }
              },
            );
          },
          codeAutoRetrievalTimeout: (String verificationId){

          }
      );
    }on FirebaseAuthException catch(e){
      showSnackBar(context, e.message!);
    }
  }


  ///phone otp signin
  Future<void> phoneOtpSignIn(String verificationId, String smsCode, BuildContext context)async{
    
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId, 
        smsCode: smsCode);
    
    try{
      await FirebaseAuth.instance.signInWithCredential(credential).then((value) {
        Get.offAllNamed('/home');
      });
    }on FirebaseAuthException catch(e){
      showSnackBar(context, e.message!);
    }
    
  }

  ///facebook signin
  Future<User?> signInWithFacebook(BuildContext context) async {
    try {
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (result.status == LoginStatus.success) {
        final accessToken = result.accessToken;
        if (accessToken == null) {
          throw Exception("Facebook access token is null");
        }

        final OAuthCredential credential =
        FacebookAuthProvider.credential(accessToken.tokenString);

        final UserCredential userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);

        final user = userCredential.user;

        if (user != null) {
          print(" Firebase sign-in success. UID: ${user.uid}");
        } else {
          print(" Sign-in returned null user.");
        }

        return user;
      } else {
        print("Facebook login failed: ${result.status} - ${result.message}");
        return null;
      }
    } on FirebaseAuthException catch (e) {
      print("FirebaseAuthException: ${e.code} - ${e.message}");
      showSnackBar(context, e.message ?? 'Firebase error');
      return null;
    } catch (e) {
      print("General Exception: $e");
      showSnackBar(context, 'Sign in failed. Try again.');
      return null;
    }
  }




  ///signout
  Future<void> signOut(BuildContext context) async {
    try {
      await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      showSnackBar(context, e.message!);
    }

  }
}
