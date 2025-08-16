import 'package:flutter/material.dart';

class PrivacypolicyPage extends StatelessWidget {
  const PrivacypolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        title: Text('Privacy Policy'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0, right: 18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15),
            Text(
              'Privacy Policy for NextSeat',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 20),
            Text(
              'At NextSeat, accessible via nextseat.com, we are deeply committed to protecting your privacy. This Privacy Policy outlines the types of information we collect and how we use, manage, and protect that information to serve you better.',
              style: TextStyle(
                fontWeight: FontWeight.w300,
                fontSize: 15
              ),
            ),
            Text(
              'Your trust is important to us, and we want you to feel confident in how we handle your data. If you have any questions or require further details about our Privacy Policy, we welcome you to reach out to us at any time.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 15
              ),
            ),
            Text(
              'This policy applies exclusively to information collected through our website and pertains only to visitors who interact with NextSeat online. It does not extend to data collected offline or through channels not directly linked to this website.',
                style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 15
              ),
            ),
            Text(
              'Our Privacy Policy was thoughtfully developed with the aid of reliable policy-generation tools to ensure transparency and compliance with best practices.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 15
              ),
            ),
          ],
        ),
      ),
    );
  }
}
