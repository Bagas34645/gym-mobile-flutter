import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavWidget extends StatelessWidget {
  final int currentIndex;
  const BottomNavWidget({super.key, required this.currentIndex});

  static const _routes = ['/home', '/training', '/membership', '/profile'];

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF1A1A2E),
      selectedItemColor: const Color(0xFF6366F1),
      unselectedItemColor: const Color(0xFF4B5563),
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedFontSize: 10,
      unselectedFontSize: 10,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: 'Beranda',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.fitness_center_rounded),
          label: 'Training',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.card_membership_outlined),
          label: 'Member',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Profil',
        ),
      ],
      onTap: (i) {
        if (i == currentIndex) return;
        Get.offAllNamed(_routes[i]);
      },
    );
  }
}
