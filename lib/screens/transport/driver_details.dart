import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';

class DriverDetails extends StatefulWidget {
  const DriverDetails({super.key});

  @override
  State<DriverDetails> createState() => _DriverDetailsState();
}

class _DriverDetailsState extends State<DriverDetails> {
  late Map<String, dynamic> driverInformation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchDriversData();
  }

  void _fetchDriversData() async{
    try{
      final snapshot = await FirebaseFirestore.instance.collection('driver_details').get();
      setState(() {
        driverInformation= snapshot.docs.first.data();
      });
    }catch(e){
      print(e);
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
            icon: Icon(Icons.arrow_back_ios_rounded)
        ),
        title: Text('Driver details'),
      ),
      body:Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.primaryGreen.withOpacity(0.2),
                  border: Border.all(
                      color: AppColors.secondaryGreen
                  )
              ),
              child: Padding(
                padding:  EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              driverInformation['driverName'] ?? 'No data',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                  color: Colors.black,
                                  letterSpacing: 0.5
                              ),
                            ),
                            Row(
                              children: [
                               Icon(Icons.star,
                               color: Colors.orange,),
                                SizedBox(width: 8,),
                                Text(
                                '4.5',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Colors.orange,
                                      letterSpacing: 0.5
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5,),
                          ],
                        ),
                        SizedBox(width: 8,),
                        Image.asset(
                          'assets/images/logo/user.png',
                          height:120,
                          width:120 ,
                          fit: BoxFit.cover,
                        )
                      ],
                    ),
                    //SizedBox(height: 5,),
                    TextButton(
                        onPressed: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (context)=> DriverDetails()));
                        },
                        child: Text('Go back to car available page')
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
        ],
      )
    );
  }
}
