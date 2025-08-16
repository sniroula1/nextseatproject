import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';

import '../../common/widgets/bottom_navigationbar.dart';

class WaletScreen extends StatelessWidget {
  const WaletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0, right: 18, top: 80),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.primaryGreen,
                  ),
                  child: Icon(Icons.menu),
                ),
                IconButton(
                    onPressed: (){
                      Navigator.of(context).pop();
                    }, 
                    icon: Icon(Icons.notifications_none))
              ],
            ),
            SizedBox(height: 15,),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                height: 55,
                width: 155,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: AppColors.secondaryGreen
                  )
                ),
                child: Center(
                  child: Text(
                    "Add Money",
                    style: TextStyle(
                      color: AppColors.secondaryGreen,
                      fontSize: 16,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 145,
                  width: 165,
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColors.secondaryGreen,
                    )
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '\$500',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 20,

                        ),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        'Available Balance',
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.6)
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  height: 145,
                  width: 165,
                  decoration: BoxDecoration(
                      color: AppColors.primaryGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.secondaryGreen,
                      )
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                          '\$200',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(height: 10,),
                      Text(
                          'Total Expend',
                        style: TextStyle(
                            color: Colors.black.withOpacity(0.6)
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Transactions',
                  style: TextStyle(
                    fontSize:18,
                    fontWeight: FontWeight.w600
                  ),
                ),
                Text(
                  'See All',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondaryGreen
                  ),
                )
              ],
            ),
            SizedBox(height: 20,),
            Container(
              height: 65,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.secondaryGreen
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child:Padding(
                padding: const EdgeInsets.symmetric(horizontal:16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/wallet/Up.png',
                          height: 40,
                          width: 40,
                        ),
                        SizedBox(width: 12,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                'Welton',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600
                              ),
                            ),
                            Text(
                                'Today at 9:20 am',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                color: Colors.black.withOpacity(0.7)
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    Text(
                      '-\$570',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height:15,),
            Container(
              height: 65,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                border: Border.all(
                    color: AppColors.secondaryGreen
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child:Padding(
                padding: const EdgeInsets.symmetric(horizontal:16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/wallet/Down.png',
                          height: 40,
                          width: 40,
                        ),
                        SizedBox(width: 12,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Natham',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600
                              ),
                            ),
                            Text(
                              'Today at 9:20 am',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  color: Colors.black.withOpacity(0.7)
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    Text(
                      '\$570',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BNavigationbar(index: 2),
    );
  }
}
