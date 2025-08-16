import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';

class RentRequest extends StatelessWidget {
  const RentRequest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios_rounded),
        ),
        title: Text('Request for rent'),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 18.0, right: 18, top: 20),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/images/location/map.png',
                        height: 25,
                        width: 25,
                      ),
                      SizedBox(width: 8,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Current location',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500
                            ),
                          ),
                          //SizedBox(height: 8,),
                          Text(
                            '2972 Westheimer Rd. Santa Ana, Illinois 85486 ',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              color: Colors.black.withOpacity(0.4),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 25,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/images/location/mapg.png',
                        height: 25,
                        width: 25,
                      ),
                      SizedBox(width: 8,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Destination',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500
                            ),
                          ),
                         // SizedBox(height: 8,),
                          Text(
                            '1901 Thornridge Cir. Shiloh, Hawaii 81063',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black.withOpacity(0.4),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 40,),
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
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Mustang Shelby GT',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                    Icons.star,
                                  size: 20,
                                  color: Colors.orange,
                                ),
                                SizedBox(width: 5,),
                                Text(
                                  '4.9',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                    color: Colors.black.withOpacity(0.3)
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                        Image.asset(
                          'assets/images/transport/detailsdemo.png',
                          height: 75,
                          width: 95,
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 20,),
                  Text(
                    'Charge',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.black.withOpacity(0.7),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Mustang',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.black.withOpacity(0.7),
                            ),
                          ),
                          Text(
                            '(per hours)',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.black.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '\$200',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.black.withOpacity(0.7),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Vat',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.black.withOpacity(0.7),
                            ),
                          ),
                          Text(
                            '(5%)',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.black.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '\$20',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.black.withOpacity(0.7),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 30,),
                  Text(
                    'Select payment method',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.black.withOpacity(0.7),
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
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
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
                        'Confirm Ride',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w500
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
