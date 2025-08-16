import 'package:flutter/material.dart';
import 'package:newseat/controller/language_change_controller.dart';
import 'package:provider/provider.dart';

class ChangelanguagePage extends StatelessWidget {
  const ChangelanguagePage({super.key});

  Widget languageOption({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String imagePath,
    required Locale locale,
  }) {
    return Consumer<LanguageChangeController>(
      builder: (context, provider, child) {
        bool isSelected = provider.appLocale.languageCode == locale.languageCode;

        return GestureDetector(
          onTap: () {
            provider.changeLanguage(locale);
          },
          child: Container(
            height: 70,
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? Colors.green : Colors.black.withOpacity(0.5),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        child: Image.asset(imagePath, fit: BoxFit.cover),
                      ),
                      const SizedBox(width: 18),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black.withOpacity(0.5),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    height: 24,
                    width: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? Colors.green : Colors.black.withOpacity(0.5),
                      ),
                    ),
                    child: isSelected
                        ? const Icon(
                      Icons.check,
                      color: Colors.green,
                      size: 17,
                    )
                        : null,
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back_ios_rounded)),
        title: const Text('Change Language'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20),
        child: Column(
          children: [
            languageOption(
              context: context,
              title: 'English',
              subtitle: 'English',
              imagePath: 'assets/images/flag/Flag.png',
              locale: const Locale('en'),
            ),
            languageOption(
              context: context,
              title: 'Nepali',
              subtitle: 'नेपाली',
              imagePath: 'assets/images/flag/nepal.jpg',
              locale: const Locale('ne'),
            ),
          ],
        ),
      ),
    );
  }
}
