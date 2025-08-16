import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/screens/authentication/signin_screen.dart';
import 'package:newseat/screens/authentication/signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 102.0,left: 18, right: 18),
            child: Container(
              child:Image.asset(
                'assets/images/welcome/welcome.png',
                height:300,
                width: MediaQuery.of(context).size.width,
              ),
            ),
          ),
          SizedBox(height: 20,),
          Text(
              'Welcome',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w500
            ),
          ),
          SizedBox(height: 5,),
          Text(
            'Have a better sharing experience',
            style: TextStyle(
              fontSize: 18,
              color: Colors.black.withOpacity(0.5),
            ),
          ),
          SizedBox(
            height: 140,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: InkWell(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SignupScreen()));
              },
              child: Container(
                height: 54,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: AppColors.secondaryGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    'Create an account',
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
          SizedBox(height: 25,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: InkWell(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SigninScreen()));
              },
              child: Container(
                height: 54,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.primaryGreen,
                  )
                ),
                child: Center(
                  child: Text(
                    'Log In',
                    style: TextStyle(
                        color: AppColors.primaryGreen,
                        fontSize: 17,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
