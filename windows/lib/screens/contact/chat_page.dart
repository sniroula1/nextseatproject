import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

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
        title: Text('Chat'),
      ),
      body: Stack(
        children:[
          Padding(
          padding: const EdgeInsets.only(left: 18.0, right: 18, top: 15),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/chat_page/profile.png',
                          height: 36,
                          width: 36,
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 55,
                              width: 135,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(16),
                                  bottomLeft: Radius.circular(22),
                                  topRight: Radius.circular(16),
                                ),
                                color: Colors.grey[200],
                              ),
                              child: Center(
                                child: Text('Good Evening!'),
                              ),
                            ),
                            SizedBox(height: 8),
                            Container(
                              height: 75,
                              width: 250,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(16),
                                  bottomLeft: Radius.circular(22),
                                  topRight: Radius.circular(16),
                                ),
                                color: Colors.grey[200],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Center(
                                  child: Text('Welcome to NEW SEAT Customer Service.'),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        height: 75,
                        width: 250,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(16),
                            bottomLeft: Radius.circular(22),
                            topLeft: Radius.circular(16),
                          ),
                          border: Border.all(color: AppColors.secondaryGreen),
                          color: AppColors.primaryGreen.withOpacity(0.2),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Center(
                            child: Text('Welcome to NEW SEAT Customer Service.'),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
          SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          'assets/images/chat_page/plus.png',
                          height:24,
                          width: 24,
                        ),
                        Container(
                          height: 50,
                          width: 280,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.black.withOpacity(0.3),
                            )
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0, right: 2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  child: TextField(
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: 'Type your message',
                                    ),
                                  ),
                                ),
                                Image.asset(
                                    'assets/images/chat_page/smile.png',
                                  height: 24,
                                  width: 24,
                                )
                              ],
                            ),
                          ),
                        ),
                        Image.asset(
                          'assets/images/chat_page/send.png',
                          height: 28,
                          width: 28,
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
    ],
      ),
    );
  }
}
