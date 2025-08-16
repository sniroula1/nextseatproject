import 'package:flutter/material.dart';
import 'package:newseat/screens/authentication/signin_screen.dart';
import 'package:newseat/screens/authentication/welcome_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'image': 'assets/images/onboarding/Anywhere.png',
      'title': 'Anywhere you are',
      'subtitle':
      'Sell houses easily with the help of Listenoryx and to make this line big I am writing more.',
    },
    {
      'image': 'assets/images/onboarding/Atanytime.png',
      'title': 'At anytime',
      'subtitle':
      'Sell houses easily with the help of Listenoryx and to make this line big I am writing more.',
    },
    {
      'image': 'assets/images/onboarding/Frame.png',
      'title': 'Book your car',
      'subtitle':
      'Sell houses easily with the help of Listenoryx and to make this line big I am writing more.',
    },
  ];

  void _next() {
    if (_currentPage < onboardingData.length - 1) {
      _controller.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut);
    } else {
      // Navigate to home/login
      print('Go tapped!');
    }
  }

  void _skip() {
    // You can navigate directly to login or home
   Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> WelcomeScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: onboardingData.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              final data = onboardingData[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    Align(
                      alignment: Alignment.topRight,
                      child: TextButton(
                        onPressed: _skip,
                        child: const Text("Skip"),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Image.asset(
                      data['image']!,
                      height: 300,
                    ),
                    const SizedBox(height: 50),
                    Text(
                      data['title']!,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      data['subtitle']!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black.withOpacity(0.6),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
          // Bottom Button
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  if (_currentPage == onboardingData.length - 1) {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => WelcomeScreen()),
                    );
                  } else {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: Container(
                  height: 64,
                  width: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green,
                    border: Border.all(color: Colors.black12, width: 2),
                  ),
                  child: Center(
                    child: _currentPage == onboardingData.length - 1
                        ? const Text(
                      'Go',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                        : const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
