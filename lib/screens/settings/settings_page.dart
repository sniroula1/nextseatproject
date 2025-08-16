import 'package:flutter/material.dart';
import 'package:newseat/common/styles/colors.dart';
import 'package:newseat/l10n/app_localizations.dart';
import 'package:newseat/screens/settings/changelanguage_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              Navigator.of(context).pop();
            }, 
            icon: Icon(Icons.arrow_back_ios_rounded)),
        title: Text(AppLocalizations.of(context)!.settings),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(
          children: [
            SizedBox(height: 40,),
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.secondaryGreen,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.changepassword,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 17
                      ),
                    ),
                    IconButton(
                        onPressed: (){},
                        icon: Icon(Icons.chevron_right)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15,),
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.secondaryGreen,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.changelanguage,
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 17
                      ),
                    ),
                    IconButton(
                        onPressed: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (context)=> ChangelanguagePage())) ;
                        },
                        icon: Icon(Icons.chevron_right)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15,),
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.secondaryGreen,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.privacypolicy,
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 17
                      ),
                    ),
                    IconButton(
                        onPressed: (){},
                        icon: Icon(Icons.chevron_right)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15,),
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.secondaryGreen,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.contactus,
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 17
                      ),
                    ),
                    IconButton(
                        onPressed: (){},
                        icon: Icon(Icons.chevron_right)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15,),
            Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.secondaryGreen,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.deleteaccount,
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 17
                      ),
                    ),
                    IconButton(
                        onPressed: (){},
                        icon: Icon(Icons.chevron_right)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
