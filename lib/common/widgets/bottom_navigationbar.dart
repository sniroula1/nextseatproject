import 'package:flutter/material.dart';
import 'package:newseat/screens/authentication/profilesetup_Screen.dart';
import 'package:newseat/screens/favourite/favourite_screen.dart';
import 'package:newseat/screens/generalpage/offer_screen.dart';
import 'package:newseat/screens/home/homepage_screen.dart';
import 'package:newseat/screens/wallet/walet_screen.dart';

import '../../l10n/app_localizations.dart';

class BNavigationbar extends StatefulWidget {
  final int index;

  BNavigationbar({super.key, this.index = 0});

  @override
  State<BNavigationbar> createState() => _BNavigationbarState();
}

class _BNavigationbarState extends State<BNavigationbar> {
  late int indexx;

  @override
  void initState() {
    indexx = widget.index;
    super.initState();
  }

  void onTabSelected(int newIndex) {
    if (newIndex == indexx) return;
    setState(() {
      indexx = newIndex;
    });

    Widget screen;
    switch (newIndex) {
      case 0:
        screen = HomepageScreen();
        break;
      case 1:
        screen = FavouriteScreen();
        break;
      case 2:
        screen = WaletScreen();
        break;
      case 3:
        screen = OfferScreen();
        break;
      default:
        screen = HomepageScreen();
    }

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => screen,
        transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 12,
      color: Colors.white,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(24),
        topRight: Radius.circular(24),
      ),
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 14,
              offset: Offset(0, -3),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              icon: 'assets/images/navigator/house.png',
              label:  AppLocalizations.of(context)!.home,
              selected: indexx == 0,
              onTap: () => onTabSelected(0),
            ),
            _buildNavItem(
              icon: 'assets/images/navigator/heart.png',
              label:  AppLocalizations.of(context)!.favourite,
              selected: indexx == 1,
              onTap: () => onTabSelected(1),
            ),
            _buildNavItem(
              icon: 'assets/images/navigator/wallet.png',
              label:  AppLocalizations.of(context)!.wallet,
              selected: indexx == 2,
              onTap: () => onTabSelected(2),
            ),
            _buildNavItem(
              icon: 'assets/images/navigator/discount.png',
              label:  AppLocalizations.of(context)!.offer,
              selected: indexx == 3,
              onTap: () => onTabSelected(3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final colorSelected = Colors.deepOrange.shade400;
    final colorUnselected = Colors.grey.shade600;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      splashColor: colorSelected.withOpacity(0.2),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? colorSelected.withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: selected ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutBack,
              child: Image.asset(
                icon,
                height: 28,
                width: 28,
                color: selected ? colorSelected : colorUnselected,
              ),
            ),
            const SizedBox(height: 6),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                fontSize: 13,
                color: selected ? colorSelected : colorUnselected,
                fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
