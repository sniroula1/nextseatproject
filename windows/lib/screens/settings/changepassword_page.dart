import 'package:flutter/material.dart';

import '../../common/styles/colors.dart';

class ChangepasswordPage extends StatefulWidget {
  const ChangepasswordPage({super.key});

  @override
  State<ChangepasswordPage> createState() => _ChangepasswordPageState();
}

class _ChangepasswordPageState extends State<ChangepasswordPage> {

  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordControler = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _newPasswordController.dispose();
    _confirmPasswordControler.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios_rounded),
        ),
        title: Text(
          'Change Password'
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0, right: 18,top: 30),
        child: Column(
          children: [
            Container(
              height: 55,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black.withOpacity(0.3)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'New Password',
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.2),
                            fontSize: 15,
                          ),
                        ),
                        controller: _newPasswordController,
                        keyboardType: TextInputType.visiblePassword,
                      ),
                    ),
                    Icon(
                      Icons.visibility_off_outlined,
                      size: 18,
                      color: Colors.black.withOpacity(0.5),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 15,),
            Container(
              height: 55,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black.withOpacity(0.3)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Confirm Password',
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.2),
                            fontSize: 15,
                          ),
                        ),
                        controller: _confirmPasswordControler,
                        keyboardType: TextInputType.visiblePassword,
                      ),
                    ),
                    Icon(
                      Icons.visibility_off_outlined,
                      size: 18,
                      color: Colors.black.withOpacity(0.5),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 30,),
            Container(
              height: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.secondaryGreen,
              ),
              child: Center(
                child: Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
