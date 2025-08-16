import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/l10n/app_localizations.dart';
import 'package:newseat/screens/authentication/profilesetup_Screen.dart';
import 'package:newseat/screens/authentication/signin_screen.dart';
import 'package:newseat/screens/firebase_logic/auth_services.dart';
import 'package:newseat/screens/generalpage/about_us.dart';
import 'package:newseat/screens/generalpage/history.dart';
import 'package:newseat/screens/generalpage/referral_screen.dart';
import 'package:newseat/screens/generalpage/vehicle_complain.dart';
import 'package:newseat/screens/settings/helpsupport_page.dart';
import 'package:newseat/screens/settings/settings_page.dart';

class ProfileDrawer extends StatefulWidget {
  const ProfileDrawer({super.key});

  @override
  State<ProfileDrawer> createState() => _ProfileDrawerState();
}

class _ProfileDrawerState extends State<ProfileDrawer> {
  Map<String, dynamic>? userInformation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchData();
    getUserDetails();
  }

  Future<Map<String, dynamic>?> getUserDetails()async{
    final uid= FirebaseAuth.instance.currentUser?.uid;
    if(uid== null) return null;
    final documentSnapshot= await FirebaseFirestore.instance.collection('users').doc(uid).get();
    return documentSnapshot.data();
  }

  Future<void> _fetchData() async{
    final uid = FirebaseAuth.instance.currentUser?.uid;
    try{
      final docRef= await FirebaseFirestore.instance.collection('users').doc(uid);
      docRef.snapshots().listen(
          (event){
            setState(() {
              userInformation = event.data() ?? {};
            });
          }
      );
    } catch(e){
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.75,
      child: SafeArea(
        child: Column(
          children: [
            // Back Arrow
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_rounded),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            SizedBox(height: 10,),
            // Profile Section
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.teal,
                    child: Image.asset(
                      'assets/images/chat_page/profile.png'
                    )
                             //   const Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  SizedBox(width: 10,),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        Text(
                          userInformation?['name'] ?? 'No data',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          userInformation?['email'] ?? 'No data',
                          style: TextStyle(color: Colors.grey),
                        ),
                        SizedBox(height: 2,),
                        InkWell(
                          onTap: () {
                            print('sending userinformation: $userInformation');
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => ProfilesetupScreen(userDetails: userInformation,)
                              ));
                            // );
                          },

                          child: Container(
                            height: 30,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.secondaryGreen,
                            ),
                            child: Center(
                              child: Text(
                                AppLocalizations.of(context)!.editProfile,
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 10),

            const SizedBox(height: 20),

            // Menu Items
            Expanded(
              child: ListView(
                children:  [
                  DrawerItem(
                      icon: Icons.history,
                      title: AppLocalizations.of(context)!.history,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => History()),
                      );
                    },
                  ),
                  DrawerItem(
                      icon: Icons.error_outline,
                      title: AppLocalizations.of(context)!.complain,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => VehicleComplain()),
                      );
                    },
                  ),
                  DrawerItem(
                      icon: Icons.group,
                      title: AppLocalizations.of(context)!.referral,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => ReferralScreen()),
                      );
                    },
                  ),
                  DrawerItem(
                      icon: Icons.info_outline,
                      title: AppLocalizations.of(context)!.aboutUs,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => AboutUs()),
                      );
                    },
                  ),
                  DrawerItem(
                      icon: Icons.settings,
                      title: AppLocalizations.of(context)!.settings,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => SettingsPage()),
                      );
                    },
                  ),
                  DrawerItem(
                      icon: Icons.help_outline,
                      title: AppLocalizations.of(context)!.helpAndSupport,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => HelpsupportPage()),
                      );
                    },
                  ),
                  DrawerItem(
                      icon: Icons.logout,
                      title: AppLocalizations.of(context)!.logout,
                    onTap: (){
                        FirebaseAuthMethods(FirebaseAuth.instance).signOut(context);
                        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SigninScreen()));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const DrawerItem({super.key, required this.icon, required this.title, required this.onTap,});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      onTap: onTap,
    );
  }
}
