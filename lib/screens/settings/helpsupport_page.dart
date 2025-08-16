import 'package:flutter/material.dart';

class HelpsupportPage extends StatelessWidget {
  const HelpsupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text(
          'Help and Support'
        ) ,
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            }, 
            icon:Icon(Icons.arrow_back_ios)
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0,right: 18),
        child: Column(
          children: [
            SizedBox(height: 15),
            Text(
             'Gracefully positioned and thoughtfully styled, every element aligns to create a harmonious design. The soft rhythm of spacing and proportion lends balance, while consistent layouts ensure seamless flow. Subtle accents enhance usability without distraction. Together, these details shape an experience that is both refined and intuitive — one where function and beauty coexist effortlessly.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 14
              ),
            ),
          ],
        ),
      ),
    );
  }
}
