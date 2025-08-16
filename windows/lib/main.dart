import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:newseat/common/constants/consts.dart';
import 'package:newseat/controller/language_change_controller.dart';
import 'package:newseat/l10n/app_localizations.dart';
import 'package:newseat/screens/authentication/signin_screen.dart';
import 'package:newseat/screens/chatpage/chat_homepage.dart';
import 'package:newseat/screens/contact/calling_screen.dart';
import 'package:newseat/screens/home/homepage_screen.dart';
import 'package:newseat/screens/home/location_homepage.dart';
import 'package:newseat/screens/home/location_page.dart';
import 'package:newseat/screens/sp.dart';
import 'package:provider/provider.dart';

void main() async {
  await _setup();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

Future<void> _setup() async {
  Stripe.publishableKey = stripePublishableKey;
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageChangeController()),
      ],
      child: Consumer<LanguageChangeController>(
        builder: (context, provider, child) {
          return MaterialApp(
            locale: provider.appLocale,
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: [Locale('en'), Locale('ne')],
            debugShowCheckedModeBanner: false,
            home: AuthWrapper()
          );
        },
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot){
          //if still loading
          if (snapshot.connectionState == ConnectionState.waiting){
            return Scaffold(
              body: Center(child: CircularProgressIndicator())
            );
          }
          //if logged in
          if(snapshot.hasData){
            return HomepageScreen();
          }
          //if not logged in
          return SigninScreen();
        }
    );
  }
}

