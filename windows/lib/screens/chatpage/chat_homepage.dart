import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newseat/screens/chatpage/chatpage_screen.dart';
import 'package:newseat/screens/firebase_logic/auth_services.dart';

class ChatHomepage extends StatefulWidget {
  const ChatHomepage({super.key});

  @override
  State<ChatHomepage> createState() => _ChatHomepageState();
}

class _ChatHomepageState extends State<ChatHomepage> {
  final user = FirebaseAuth.instance.currentUser;

  //instance of auth
  final _firebaseAuth = FirebaseAuth.instance;
  String currentUserID = "";

  //sign user out
  void signOut() {
    final authService = FirebaseAuthMethods(
      FirebaseAuth.instance,
    ).signOut(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Chat Homepage'),

            Text(
              'Logged in as: ${_firebaseAuth.currentUser?.email ?? "Unknown"}',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),

        actions: [IconButton(onPressed: signOut, icon: Icon(Icons.logout))],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Show UID and Email
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Logged in as:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text('Email: ${user?.email ?? "N/A"}'),
                Text('UID: ${user?.uid ?? "N/A"}'),
              ],
            ),
          ),
          Divider(),

          // The user list
          Expanded(child: _buildUserList()),
        ],
      ),
    );
  }

  //build a list of users except for the current logged in user
  Widget _buildUserList() {
    return StreamBuilder(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Error');
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text('loading...');
        }
        return ListView(
          children:
          snapshot.data!.docs
              .map<Widget>((doc) => _buildUserListItem(doc))
              .toList(),
        );
      },
    );
  }

  Widget _buildUserListItem(DocumentSnapshot document) {
    Map<String, dynamic> data = document.data()! as Map<String, dynamic>;

    // Skip current user
    if (_firebaseAuth.currentUser!.email == data['email']) {
      return SizedBox.shrink();
    }

    return ListTile(
      title: Text(data['email']),
      subtitle: Text(document.id, style: TextStyle(fontSize: 10)),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ChatpageScreen(
                  recieverUserEmail: data['email'],
                  currentUserID: currentUserID!,
                  recieverUserID: document.id,
                ),
          ),
        );
      },
    );
  }
}