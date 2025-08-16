import 'package:flutter/material.dart';

class DeleteaccountPage extends StatelessWidget {
  const DeleteaccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delete Account'),
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            }, 
            icon: Icon(Icons.arrow_back_ios)
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0, right: 12,top: 30),
        child: Column(
          children: [
            Text(
              'Are you sure you want to delete your account? Before proceeding, please take a moment to understand the impact of this action.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 14
              ),
            ),
            Text(
              'Deleting your account will permanently remove your personal information from our database. Additionally, your email address will be marked as reserved and cannot be used to create a new account in the future.',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 14
              ),
            ),
            SizedBox(height: 40,),
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.red
              ),
              child: Center(
                child: Text(
                  'Delete',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w500
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
