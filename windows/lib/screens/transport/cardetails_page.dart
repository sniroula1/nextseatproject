import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';

class CardetailsPage extends StatefulWidget {
  final Map<String, dynamic> availableCarDetails;
  const CardetailsPage({
    super.key,
    required this.availableCarDetails,
  });

  @override
  State<CardetailsPage> createState() => _CardetailsPageState();
}

class _CardetailsPageState extends State<CardetailsPage> {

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
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10,),
              Text(
               widget.availableCarDetails['vehicleName']??'',
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black.withOpacity(0.6),
                    fontSize: 22
                ),
              ),
              SizedBox(height:3,),
              Row(
                children: [
                  Icon(
                      Icons.star,
                    color: Colors.orange,
                    size: 18,
                  ),
                  SizedBox(width: 3,),
                  Text(
                      '4.9',
                    style: TextStyle(
                      color: Colors.black.withOpacity(0.4)
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                      Icons.arrow_back_ios_rounded,
                    size: 18,
                  ),

                  Image.asset(
                    'assets/images/transport/detailsdemo.png',
                    height: 160,
                    width: 265,
                    fit: BoxFit.cover,
                  ),

                  Icon(Icons.arrow_forward_ios_rounded,
                    size: 18,
                  ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Specifications',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black.withOpacity(0.6),
                        fontSize: 22
                    ),
                  ),
                  SizedBox(height: 15,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.secondaryGreen,
                          ),
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.primaryGreen.withOpacity(0.1)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/transport/maxpower.png',
                              height: 24,
                              width: 24,
                              fit: BoxFit.cover,
                            ),
                            SizedBox(height: 4,),
                            Text(
                                'Max. Power',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 10
                              ),
                            ),
                            Text(
                                widget.availableCarDetails['maximumPower']?? '',
                              style: TextStyle(

                                  fontSize: 8
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.secondaryGreen,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.primaryGreen.withOpacity(0.1)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/transport/Fual.png',
                              height: 24,
                              width: 24,
                              fit: BoxFit.cover,
                            ),
                            SizedBox(height: 4,),
                            Text(
                              'Fuel',
                              style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 10
                              ),
                            ),
                            Text(
                              widget.availableCarDetails['vehicleFuel']?? '',
                              style: TextStyle(

                                  fontSize: 8
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.secondaryGreen,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.primaryGreen.withOpacity(0.1)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/transport/Speed.png',
                              height: 24,
                              width: 24,
                              fit: BoxFit.cover,
                            ),
                            SizedBox(height: 4,),
                            Text(
                              'Max. speed',
                              style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 10
                              ),
                            ),
                            Text(
                              widget.availableCarDetails['vehicleMaximumSpeed']?? '',
                              style: TextStyle(

                                  fontSize: 8
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.secondaryGreen,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.primaryGreen.withOpacity(0.1)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/transport/Cycle.png',
                              height: 24,
                              width: 24,
                              fit: BoxFit.cover,
                            ),
                            SizedBox(height: 4,),
                            Text(
                              widget.availableCarDetails['vehicleMph']?? '',
                              style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 10
                              ),
                            ),
                            Text(
                              '2.5 sec',
                              style: TextStyle(
                                  fontSize: 8
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30,),
                  Text(
                    'Car features',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black.withOpacity(0.6),
                        fontSize: 22
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    height: 44,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.secondaryGreen,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.primaryGreen.withOpacity(0.1)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Model',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black.withOpacity(0.6)
                            ),
                          ),
                          Text(
                            widget.availableCarDetails['vehicleModel']?? '',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Container(
                    height: 44,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.secondaryGreen,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.primaryGreen.withOpacity(0.1)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Capacity',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),
                          ),
                          Text(
                            widget.availableCarDetails['vehicleCapacity']?? '',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Container(
                    height: 44,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.secondaryGreen,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.primaryGreen.withOpacity(0.1)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Color',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),
                          ),
                          Text(
                              widget.availableCarDetails['vehicleColor']?? '',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Container(
                    height: 44,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.secondaryGreen,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.primaryGreen.withOpacity(0.1)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Fuel type',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),
                          ),
                          Text(
                              widget.availableCarDetails['fuelType']?? '',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Container(
                    height: 44,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.secondaryGreen,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.primaryGreen.withOpacity(0.1)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Gear type',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),
                          ),
                          Text(
                            widget.availableCarDetails['gearType']?? '',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withOpacity(0.6)
                            ),)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height:50,
                        width: 165,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: AppColors.secondaryGreen
                            )
                        ),
                        child: Center(child: Text(
                          'Book later',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondaryGreen
                          ),
                        )),
                      ),
                      Container(
                        height:50,
                        width: 165,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.secondaryGreen

                        ),
                        child: Center(child: Text(
                          'Ride Now',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white
                          ),
                        )),
                      )
                    ],
                  ),
                  SizedBox(height: 100,)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
