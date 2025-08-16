import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';

class Thankyou extends StatelessWidget {
  const Thankyou ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios)),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0, right: 18, top: 150),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/welcome/tick.png',
                    height: 124,
                    width: 124,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 20,),
                Text(
                  'Thank you',
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 20
                  ),
                ),
                SizedBox(height: 4,),
                Text(
                  'Your booking has been placed.',
                  style: TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 12
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: Container(
                height: 50,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.secondaryGreen
                ),
                child: Center(
                  child: Text(
                    'Confirm Ride',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
