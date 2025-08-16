import 'package:flutter/material.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios_rounded)),
        title: Text('About Us'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0,right: 18,top: 20),
        child: Column(
          children: [
            Text(
              'Welcome to NextSeat – a professional rideshare platform committed to delivering reliable, efficient, and rewarding transportation experiences. At NextSeat, we don’t just offer rides—we create opportunities.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 15
              ),
            ),
            Text(
              'Our platform is designed with a strong focus on consistency, rider satisfaction, and driver earnings. We are passionate about reshaping the future of rideshare by building a community rooted in trust, convenience, and opportunity for all.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 15
              ),
            ),
            Text(
              'Whether you\'re a passenger seeking safe and on-time rides or a driver looking to maximize your income with flexibility, NextSeat is here for you. We are continuously growing and improving to provide the most seamless rideshare service possible.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 15
              ),
            ),
            Text(
              'We’re glad to have you with us on this journey. Stay tuned as we continue to share updates, features, and stories from the road. Your support and engagement drive us forward—thank you for riding with NextSeat.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 15
              ),
            )
          ],
        ),
      ),
    );
  }
}
