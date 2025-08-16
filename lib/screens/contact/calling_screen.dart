import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';

class CallingScreen extends StatelessWidget {
  const CallingScreen({super.key});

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
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Center Profile Image
            Column(
              children: [
                SizedBox(height: 50),
                Center(
                  child: Image.asset(
                    'assets/images/chat_page/profile.png',
                    height: 100,
                    width: 100,
                  ),
                ),
                SizedBox(height: 10,),
                Text(
                    'Sergio Ramasis',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 26,
                    color: Colors.black.withOpacity(0.5)
                  ),
                ),
                SizedBox(height: 8,),
                Text(
                  'Calling...',
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                      color: Colors.black.withOpacity(0.3)
                  ),
                )
              ],
            ),

            // Bottom Row of Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey[200],
                  child: Image.asset(
                    'assets/images/chat_page/Back.png',
                    height: 28,
                    width: 28,
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey[200],
                  child: Image.asset(
                    'assets/images/chat_page/microphone.png',
                    height: 28,
                    width: 28,
                  ),
                ),
                CircleAvatar(
                  radius: 35,
                  backgroundColor: AppColors.secondaryGreen.withOpacity(0.9),
                  child: Image.asset(
                    'assets/images/chat_page/Call.png',
                    color: Colors.white,
                    height: 50,
                    width: 50,
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey[200],
                  child: Image.asset(
                    'assets/images/chat_page/Camera.png',
                    height: 28,
                    width: 28,
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey[200],
                  child: Image.asset(
                    'assets/images/chat_page/more.png',
                    height: 28,
                    width: 28,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
