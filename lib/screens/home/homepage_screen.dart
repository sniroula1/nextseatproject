import 'package:flutter/material.dart';
import 'package:newseat/common/widgets/bottom_navigationbar.dart';
import 'package:newseat/screens/generalpage/profile_drawer.dart';
import '../../common/styles/colors.dart';

class HomepageScreen extends StatefulWidget {
  const HomepageScreen({super.key});

  @override
  State<HomepageScreen> createState() => _HomepageScreenState();
}

class _HomepageScreenState extends State<HomepageScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const ProfileDrawer(),
      body: Stack(
        children: [
          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"), // put your image here
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Semi-transparent overlay if needed
          Container(
            color: Colors.black.withOpacity(0.3),
          ),
          // Top content
          Padding(
            padding: const EdgeInsets.only(left: 18.0, right: 18, top: 60),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        _scaffoldKey.currentState!.openDrawer();
                      },
                      child: Container(
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.primaryGreen,
                        ),
                        child: const Icon(Icons.menu, color: Colors.white),
                      ),
                    ),
                    const Icon(
                      Icons.notifications_active_outlined,
                      color: Colors.white,
                    ),
                  ],
                ),
                // Other content can go here
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BNavigationbar(index: 0),
    );
  }
}
