import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';

class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Amount'),
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            icon:Icon( Icons.arrow_back_ios_rounded)),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 60,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: Colors.black.withOpacity(0.5)
                  )
              ),
            ),
            SizedBox(height: 15,),
            Container(
              height: 60,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: Colors.black.withOpacity(0.5)
                  )
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 8),
                child: TextField(
                 decoration: InputDecoration(
                   enabledBorder: InputBorder.none,
                   hintText: 'Account Number',
                   hintStyle: TextStyle(
                     color: Colors.black.withOpacity(0.5),
                     fontWeight: FontWeight.w400
                   )
                 ),
                ),
              ),
            ),
            SizedBox(height: 20,),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: 55,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.secondaryGreen
                  ),
                  child: Center(
                    child: Text(
                      'Save Payment Method',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30,),
            Text(
              'Select Payment Method',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 15,),
            Container(
              height: 80,
              width: MediaQuery.of(context).size.width,
              decoration:BoxDecoration(
                  border: Border.all(
                    color: AppColors.secondaryGreen,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.primaryGreen.withOpacity(0.1)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Image.asset(
                      'assets/images/payment/Payment.png',
                      height: 55,
                      width: 55,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '**** **** **** 8970',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.black.withOpacity(0.6)
                        ),
                      ),
                      Text(
                        'Expires: 12/26',
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black.withOpacity(0.3)
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
