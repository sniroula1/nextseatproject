import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newseat/screens/chatpage/chat_bubble.dart';
import 'package:newseat/screens/chatpage/chat_service.dart';

class ChatpageScreen extends StatefulWidget {
  final String recieverUserEmail;
  final String recieverUserID;
  final String currentUserID;
  const ChatpageScreen({
    super.key,
    required this.recieverUserEmail,
    required this.currentUserID,
    required this.recieverUserID,
  });

  @override
  State<ChatpageScreen> createState() => _ChatpageScreenState();
}

class _ChatpageScreenState extends State<ChatpageScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ChatService _chatService = ChatService();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;



  void sendMessage() async {
    //only senf message if there is something to senf
    if (_messageController.text.isNotEmpty) {
      await _chatService.sendMessage(
        widget.recieverUserID,
        _messageController.text,
        widget.currentUserID
      );
      // clear the text controller after sending the message
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.recieverUserEmail)),
      body:
      //messages
      Column(
        children: [
          Expanded(child: _buildMessageList()),
          _buildMessageInput(),
          SizedBox(height: 25),
        ],
      ),

      //user input
    );
  }

  //build message list
  Widget _buildMessageList() {
    return StreamBuilder(
      stream: _chatService.getMessages(
        widget.currentUserID,
        widget.recieverUserID,
      ),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          print('Error${snapshot.error}');
          return Text('Error${snapshot.error}');
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text('Loading...');
        }

        return ListView(
          children:
              snapshot.data!.docs
                  .map((document) => _buildMessageItem(document))
                  .toList(),
        );
      },
    );
  }

  //build message item
  Widget _buildMessageItem(DocumentSnapshot document) {
    Map<String, dynamic> data = document.data() as Map<String, dynamic>;
    final bool isCurrentUser = data['senderId'] == widget.currentUserID;
    //align the messages to the right if the sender is the current user, otherwise to the left
    var alignment =
        (data['senderId'] == _firebaseAuth.currentUser!.uid)
            ? Alignment.centerRight
            : Alignment.centerLeft;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Container(
        child: Column(
          crossAxisAlignment:
              (data['senderId'] == widget.currentUserID)
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
          mainAxisAlignment:
              (data['senderId'] == widget.currentUserID)
                  ? MainAxisAlignment.end
                  : MainAxisAlignment.start,
          children: [
            Text(data['senderEmail']),
            SizedBox(height: 5),
            ChatBubble(
              message: data['message'],
              isCurrentUser: isCurrentUser,
            ),

          ],
        ),
      ),
    );
  }

  //building message input
  Widget _buildMessageInput() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Row(
        children: [
          //textfield
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Enter message',
                  ),
                  obscureText: false,
                ),
              ),
            ),
          ),
          //send button
          IconButton(
            onPressed: sendMessage,
            icon: Icon(Icons.arrow_upward, size: 40),
          ),
        ],
      ),
    );
  }
}
