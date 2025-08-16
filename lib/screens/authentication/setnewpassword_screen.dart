import 'package:flutter/material.dart';

import '../../common/styles/colors.dart';

class SetnewpasswordScreen extends StatefulWidget {
  const SetnewpasswordScreen({super.key});

  @override
  State<SetnewpasswordScreen> createState() => _SetnewpasswordScreenState();
}

class _SetnewpasswordScreenState extends State<SetnewpasswordScreen> {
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
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16, top: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 70.0),
              child: Column(
                children: [
                  Container(

                    child: Text(
                      'Set New password',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 22,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  SizedBox(height: 8,),
                  Container(

                    child: Text(
                      'Set your new password',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.black.withOpacity(0.4),
                        fontSize: 15,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Container(
              height: 55,
              width: 360,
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
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Enter Your New Password',
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.2),
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    Icon(
                      Icons.visibility_off_outlined,
                      size: 18,
                      color: Colors.black.withOpacity(0.5),
                    )
                  ],
                ),
              ),
            ),
           SizedBox(height: 20,),
            Container(
              height: 55,
              width: 360,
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
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Confirm Password',
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.2),
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    Icon(
                      Icons.visibility_off_outlined,
                      size: 18,
                      color: Colors.black.withOpacity(0.5),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 4,),
            Text(
              'Atleast 1 number or a special character',
              style: TextStyle(
                color: Colors.black.withOpacity(0.5),
              ),
            ),
            SizedBox(height: 40,),
            Container(
              height: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.secondaryGreen,
              ),
              child: Center(
                child: Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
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
