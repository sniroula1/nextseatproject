import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/screens/transport/cardetails_page.dart';
import 'package:newseat/screens/transport/driver_details.dart';

class CarAvailable extends StatefulWidget {
  const CarAvailable({super.key});

  @override
  State<CarAvailable> createState() => _CarAvailableState();
}

class _CarAvailableState extends State<CarAvailable> {
  List<Map<String, dynamic>> vehicleInformation = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('vehicle_details')
          .where('isAvailable', isEqualTo: true)
          .get();

      setState(() {
        vehicleInformation = snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
      });
    } catch (e) {
      print('Error: $e');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios)
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            Text(
              'Available cars for ride',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.6),
                  fontSize: 22
              ),
            ),
            SizedBox(height: 40,),
            Expanded(
                child: ListView.builder(
                  itemCount: vehicleInformation.length,
                    itemBuilder: (context, index){
                    final carDetails=vehicleInformation[index];
                    return InkWell(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context)=> CardetailsPage(availableCarDetails: carDetails)));
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20.0),
                        child: Container(
                          //height: 170,
                          width: 370,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.primaryGreen.withOpacity(0.2),
                              border: Border.all(
                                  color: AppColors.secondaryGreen
                              )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                         carDetails['vehicleName'] ?? 'No data',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 20,
                                              color: Colors.black.withOpacity(0.5),
                                              letterSpacing: 0.5
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              carDetails['vehicleModel'] ?? 'No data',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 15,
                                                  color: Colors.black.withOpacity(0.3),
                                                  letterSpacing: 0.5
                                              ),
                                            ),
                                            SizedBox(width: 5,),
                                            Container(
                                              height: 13,
                                              width: 1,
                                              color: Colors.black.withOpacity(0.3),
                                            ),
                                            SizedBox(width: 5,),
                                            Text(
                                              carDetails['vehicleNumber'] ?? 'No data',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 15,
                                                  color: Colors.black.withOpacity(0.3),
                                                  letterSpacing: 0.5
                                              ),
                                            ),
                                            SizedBox(width: 5,),
                                            Container(
                                              height: 13,
                                              width: 1,
                                              color: Colors.black.withOpacity(0.3),
                                            ),
                                            SizedBox(width: 5,),
                                            Text(
                                              carDetails['vehicleColor'] ?? 'No data',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 15,
                                                  color: Colors.black.withOpacity(0.3),
                                                  letterSpacing: 0.5
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 5,),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.location_on,
                                              size: 17,
                                            ),
                                            Text('800m'),
                                            Text(' (5 mins away)'),
                                          ],
                                        )
                                      ],
                                    ),
                                    SizedBox(width: 8,),
                                    Image.asset(
                                      'assets/images/transport/demo.png',
                                      height: 70,
                                      width:120 ,
                                      fit: BoxFit.fill,
                                    )
                                  ],
                                ),
                                //SizedBox(height: 5,),
                                TextButton(
                                    onPressed: (){
                                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=> DriverDetails()));
                                    },
                                    child: Text('view driver details')
                                ),
                                //SizedBox(height: 10,),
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
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                    }
                )
            ),
          ],
        ),
      ),
    );
  }
}
