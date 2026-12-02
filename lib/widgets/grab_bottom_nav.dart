import 'package:flutter/material.dart';
import '../theme/grab_theme.dart';

class GrabBottomNav extends StatelessWidget {
  const GrabBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: GrabColors.surface,
      selectedItemColor: GrabColors.primary,
      unselectedItemColor: GrabColors.textSecondary,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      currentIndex: 0,
      onTap: (_) {},
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_filled),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.explore_outlined),
          label: 'Moments',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.account_balance_wallet_outlined),
          label: 'Payment',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.widgets_outlined),
          label: 'Activity',
        ),
        BottomNavigationBarItem(
          icon: Badge(
            label: const Text(
              '3',
              style: TextStyle(fontSize: 10, color: Colors.white),
            ),
            child: const Icon(Icons.chat_bubble_outline),
          ),
          label: 'Messages',
        ),
      ],
    );
  }
}
